Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179208;
	b=jN5FdjiAwdRULEqXm8NgVVZfzwG86doMA5EV57axuQMsdF10JgR1QP6OjAekt9o/n4oR
	 szvSV5Ye1+8jeCWYyPH3wY82QPh2Yfiy9lGDR6opvbyScx4JMR/UgpNXNOCqWxZFg6U8I
	 uUqiPQfdwz52f/z9EhvMRgE8fDFyfjjYP/k4Z8JgMME+IPpQcPwnDkjzOk32i7xYUmeo+
	 ZxgQ8Z119budeJILhvye2zqYDfThMpZGnriE9IN+qzGlQfihoP1qsZdUO+l3eie7QJlFv
	 3OeyeHZDbHKQBWdMdb1PsDgpV9RAfJbRNPUccE3IJQHPypXAYCdn1vOxr/RuNFwmO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179208;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=clV5N01qFubAhb4GDXxpLr3A6SLmwKtBp1PHgEZyQuQ=;
	b=Lhs7sX+XvCaTR/yFN+TgZJm1yvmoTpnQx0kYOcVCNeJJLQUC2SOc9vANB3+H4l5fGGEi
	 5s86GYSoIpZBdmjv/F2D1FiydHO1UpbQ/G/qvemgEl2vUgUxaR7hQH0/R64V1z+EWI4j4
	 PB/qk/U0Vy5lFaLahQ1A33SW0sXktakreR2TCveeWq0XKYMIsJU0JgvMYpJTJyaFoPRNJ
	 41oIrvS2xak3tGEMhZ8kJjnGI7B7tbM4+9RROeJxjrrAOvpbsFw0LugqfvAehfCrmMVd4
	 HVIys/dDfhriyY1g3o0QrPERejZujNhItItezxiehOCJmHl+Of19BVa4W4s6X68wk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43E0606A31F
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 06:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06714787|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0727325-0.00817634-0.919091;FP=12462847882783360210|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kVpI56a_1798179196;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kVpI56a_1798179196 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:13:16 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org,
	linux_oss@crudebyte.com,
	simon.horman@corigine.com,
	wangxiaolei01@kaihong.com
Cc: v9fs@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] 9p/trans_virtio: refuse hibernation in the virtio transport
Date: Fri, 25 Dec 2026 06:12:36 +0000
Message-Id: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Mounting a 9p filesystem over virtio and then suspending the system leaves
every access to the mount point stuck in uninterruptible sleep.  This
happens with s2idle, S3 and S4 alike on a default QEMU configuration.

For s2idle and S3 the hang comes from the device being reset on resume.
QEMU can advertise No_Soft_Reset in the PCI PM capability, and with
x-pcie-pm-no-soft-reset=on the virtio PCI layer skips the reset, so the
s2idle and S3 paths never call into the driver at all: the filesystem
keeps working across the suspend without any help from 9p.

S4 cannot be covered that way.  It is a real power off, the QEMU process
is destroyed and the V9fsState on the host side - fid table, open file
state, session - goes with it, so the guest inevitably comes back with a
session that no longer exists on the other end.

Since No_Soft_Reset already makes s2idle and S3 work with no driver
involvement, there is no reason to build a second recovery mechanism for
the remaining S4 case alone.

The driver can be present without any 9p filesystem mounted: the virtio
device is probed at boot and the transport channel exists, but no session
has been established on it yet.  Such a channel must not block suspend,
so the rejection only applies when chan->inuse is set, that is after
p9_virtio_create() has bound a client to the channel.

Without a ->freeze callback virtio_device_freeze() succeeds, the system
goes to sleep and the damage only shows up after resume.  Refuse the
transition explicitly instead.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 net/9p/trans_virtio.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf673..7ba421c89bec8 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -773,8 +773,29 @@ static void p9_virtio_remove(struct virtio_device *vdev)
 	kfree(chan->tag);
 	kfree(chan->vc_wq);
 	kfree(chan);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int p9_virtio_freeze(struct virtio_device *vdev)
+{
+	struct virtio_chan *chan = vdev->priv;
+	int ret = 0;
+
+	mutex_lock(&virtio_9p_lock);
+	if (chan->inuse) {
+		pr_warn("9pnet-virtio: suspend/resume not yet supported\n");
+		ret = -EOPNOTSUPP;
+	}
+	mutex_unlock(&virtio_9p_lock);
+
+	return ret;
+}
 
+static int p9_virtio_restore(struct virtio_device *vdev)
+{
+	return 0;
 }
+#endif
 
 static struct virtio_device_id id_table[] = {
 	{ VIRTIO_ID_9P, VIRTIO_DEV_ANY_ID },
@@ -793,6 +814,10 @@ static struct virtio_driver p9_virtio_drv = {
 	.id_table	= id_table,
 	.probe		= p9_virtio_probe,
 	.remove		= p9_virtio_remove,
+#ifdef CONFIG_PM_SLEEP
+	.freeze		= p9_virtio_freeze,
+	.restore	= p9_virtio_restore,
+#endif
 };
 
 static struct p9_trans_module p9_virtio_trans = {
-- 
2.34.1

