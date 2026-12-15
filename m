Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358975;
	b=R9LL4zo3uwUjc8tpOUmjSlT0OlZTyUxoa3178V3nlapiYEFUQpq3uB/cCEq/7LLqND1A
	 pL7GpAtBl32VlLMSZNsvT87GMnZTflea7OgHR32T2ccgxZPd8AWV17y+NDZnkjpgYeEKK
	 81zbIBvsb4/qLJXPj5cKujuxw37Ztkm2anV2D7wV/QJVALrOfYKcuZkS2XRWAQ6JSp6wi
	 O0Cf3mYKHRKxqjxzH0T4/HSKeZcmb9cEJWFdnzbtLNSJ44xpab2XQeMXZLWU3xvbvNmH4
	 1PmvK3Br1f8atVtjAwItRzWbMq/EHzLk5NRpNVms9w/uU2LGo36URAI1yDUwtwRSXuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
	b=bWA/d1vWbPuScqa+MhiVIIxSGMSHJWdEJziIMgeYgA1kBiYIO6KwSifvTAiHFuDNDsHz
	 QbC7jwyT0aeR+Y2C1BpvSYG8KnCkCGUIE/1V3+v7ON3uvvReQyRb8bQuHiJVl7SbrD6to
	 ZrnoDBNhEnpIcjLVANSVRHqoNp2jMuV7PIfee/S/qgg+2rerT7AI1maLUYqvKrGbozYtj
	 9vSGZyawKDm6Yfm5BPoV0Dz8Gi5OkdKWD+zqGM4Zc+0PGo1MdsGMCCQY6dKFAnE5C53i+
	 4uDC/bLIPhNdRaGKs++NMRlyN59HZ0Je2gzHUpQk91SefZvRm+bRe1Ljvr7Bl+qqcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBBP5xt5;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A66606A324
	for <v9fs@lists.linux.dev>; Tue, 15 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A66606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBBP5xt5
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4af173320f9so633862b6e.2
        for <v9fs@lists.linux.dev>; Tue, 15 Dec 2026 10:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358974; x=1797963774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=yBBP5xt5O9YHXU91BGx3JScXUUCTkEkg+ycmRuQ9AQmTdqipVnBtbToFF1YWuNT1E5
         Yc1grvPMw16vKA21tgQ9a0AiJJOzmwtJQk13gUTz1xL4cgyD0tCvxkWjZwVpIXgsSKFp
         kJ2cXvUsyISCyAxuMhMGseVrGE1rK0kHBRj/Z8DFv18Uap6uxKwQWjKMzzxyVlDsMAzc
         QMeCi5pUkg07BB0w5VenzFOe2JRyKQJ1prrcS8QuYKBewC60xcnClmivRUObPufk1FG6
         6R0YkWdOHe3F4+vTBxdWF73obuOkrFb/uqP4pvP7HyWuTqJovAJCT7l/RCs39H8tVF68
         gWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358974; x=1797963774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=URCGXbQD9cBwkv81+m73b4dCfqmux9ZHHmgvg94YEuU9CLG9WV1cmsBp/u6pWdDg+k
         Z8DE9LG6ZZn0yUCQbJX4Q7vjytlWEmhfLjt1Y3azIQixOUQ6lfEd9lfHZWw/zbZMhTEX
         bEOIsQht6sTlzi3rwdi8nTGzo2pOgEBotima9AiaQzUjSnhXTCyrLgBDFPpEHaakQseV
         qvIY7FAVTTFKz8DfrOuq1rfNVNer6MA1I5IHajxJ3kiEmglk+zcrnBMEdd0SP8b1os4A
         qsHL/MSAUzI9XQk/y7bhA/O2d/Om28CGYW9dgpjnsvy6Ia/1pJjdAZVfuLMl8cyAelGf
         Tq0Q==
X-Forwarded-Encrypted: i=1; AL+hErG7J6lrylpnY6nQnXIB0VAKXFnKfxG1CvZGa0HO101xlGb1oYsU74BG3AbCds8gg7wyPe92@lists.linux.dev
X-Gm-Message-State: AB4q+uGgbSb1VgvZieqj+Ds8iZ2MKEhb50EzxFz3rsiS500MhYDvy8wm
	HN8JSwzZ0aDU02Vz4hxtaNLBPz70vp3sv2VwTRC30EISV191I56g6pX3
X-Gm-Gg: AZFdTZfeAsFgtAWC4QSP05HQ9v8x+TmObWr0a1Eb9I3Wt6ppObE27hELCJ/e5/PNlqi
	2Qf1kpwqoORM/nQO6p7C5J+/FlW7/pDjJXofdKA5qK/DbjhaJ2zdEDsJkyeSeUhzoUnvOSixg+G
	S9U+kkGO1p0EM9iJhQy6D3GuTonvEQUE1fxlCFBmXSMg0ESbtJ85L67YNyqs8rI3Ux7AU/+n+XA
	Xv7IIIsq72wmmuYYgwC44qPaQEJDErds/nsn2vDbVLXBrqjJ/BkVg+uSUIa+vaucdgVeBxCcfKQ
	uF+bRjinxY1c9z63/WB6tau6KQ0TExD+cIA8Hy3rBBOZkDCXEjR8YVSvowvZ/YILZ8de4jts4AC
	2K6sXHO9cPKrv5fAMMf19u6xfl5OVZwGFOHEZ7MI60TmrDjwl3TesDyYgogtdAN6R0IHFsHpwmy
	U217jOykBxD0/8YD5218unqqrYPa01v0B3e7im8DfmWcIDsVpsGQLjQzEDpk7HkYvNJwHE0tM8u
	T0aH7RDNgnB/zqjqzpNC3+tO3wCcs496lOy5IOPODH21FWQpFupYdsr1GXy0+MFZ8n3iUDVGViE
	2Srxf47bkyti8lOU4ifRWbRQbqMsdOVf/TPtthl3vHzIV2shJX5erz8vIN5X3g4OOeUXThmy1ZF
	6Xycb0OxONuzdjzgbY9hSx53ekpguT5eaHi3ZlW11JM+2DOgEBfFQa9WqYgpO7TZO1ig5Z20n/X
	iga4mJCQQRughQZg==
X-Received: by 2002:a05:6808:15a2:b0:579:2ebf:822b with SMTP id 5614622812f47-581f1d554admr406838b6e.40.1797358974305;
        Tue, 15 Dec 2026 10:22:54 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a1193csm1903350b6e.2.2026.12.15.10.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] 9p/trans_virtio: set up the channel before finding the virtqueue
Date: Tue, 15 Dec 2026 18:21:51 +0000
Message-ID: <20261215182251.3099912-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

p9_virtio_probe() sets vdev->priv and initializes chan->lock only after
virtio_find_single_vq() returns, but the virtqueue is live as soon as it
is found.  A device that sends a used notification that early (the spec
forbids it before DRIVER_OK) makes req_done() take a NULL channel from
vdev->priv, or take a lock that was never initialized.

Set both up before finding the virtqueue, and let req_done() use the
virtqueue it is given, since chan->vq is not set yet at that point.

Fixes: e2735b772032 ("9p: block-based virtio client")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-9p-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
  Write of size 4 at addr 0000000000000004 by task swapper/0/1
   req_done+0xd0/0x2a0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   p9_virtio_probe+0x1c4/0xab0

With it, the driver logs "requests:id 0 is not a head!" and the guest
keeps running (3/3). Without the QEMU change, both kernels boot and mount
the share. This is independent of my "9p/trans_virtio: reset device
before deleting virtqueue on probe failure" from 2026-12-03; the two
apply in either order.

 net/9p/trans_virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..0a241722cd8e 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -136,7 +136,7 @@ static void req_done(struct virtqueue *vq)
 	p9_debug(P9_DEBUG_TRANS, ": request done\n");
 
 	spin_lock_irqsave(&chan->lock, flags);
-	while ((req = virtqueue_get_buf(chan->vq, &len)) != NULL) {
+	while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
 		if (!chan->ring_bufs_avail) {
 			chan->ring_bufs_avail = 1;
 			need_wakeup = true;
@@ -614,6 +614,8 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 	}
 
 	chan->vdev = vdev;
+	vdev->priv = chan;
+	spin_lock_init(&chan->lock);
 
 	/* We expect one virtqueue, for requests. */
 	chan->vq = virtio_find_single_vq(vdev, req_done, "requests");
@@ -621,8 +623,6 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 		err = PTR_ERR(chan->vq);
 		goto out_free_chan;
 	}
-	chan->vq->vdev->priv = chan;
-	spin_lock_init(&chan->lock);
 
 	sg_init_table(chan->sg, VIRTQUEUE_NUM);
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

