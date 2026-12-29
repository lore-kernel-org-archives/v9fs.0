Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524040;
	b=B7xKSDVWWDNE+zzUpre8q1o5eBxCxcMLRWzt44ADjEGg+qmWTUKbUgH7aXWlSomv4Vx6
	 tCHdc00ggAb50W+b6sEdf+1zA4on+563BFHH60H6KluaNUDxFVknfYFY+saLQrM3wpimr
	 BRsqVBoJ6gvggayxni8Jm4oHX9jiuxr/7oQdAbuQ1lQxpgj/XtO4GreV4ASh0oOAVH96g
	 Qes0HcwN+1JbQUi8vJ3XiMkadLhxfRvFvQvZePfzq61RtopH/mbNt++SO/TVcLibPQsjF
	 swO4v8ApBjZtmGXlufZR06m1DJaBAdkRdcUKVFDrBYNtYWv0XFzH80eG7HbQUc8Er8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524040;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:Subject:From:
	 Mime-Version:X-Lms-Return-Path:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:References;
	bh=YTiy5G5xziQ+Qtd7VprgCkt80q25/WL7oxtan9oG0Io=;
	b=XSLpyzNUMaop2/LI9KPkUf/0jrknM1rLCDjW4eSabQCJ65c5V19LdYhjgBfU5ACX6um9
	 uoY8nn+cKeoNtspSUGoZTDn//Fgz+zX2wuhr9UWxunHrBz+DMYrOPFb3g5TpyeQcKiFGo
	 qNQ8UwRAoEQUEgOd2oMupM+6riFx6Bkhr5DOY9+3QW9h7IT5MdIvGQiUHwBeY58Zgci5n
	 WHb70XFNShFWSh+ugemltFKLZLocqN8A+2UQ79/5ji75Gsyu8Sk/yezNEnSTdiEJrQcwu
	 Fp4K88DDdbXNUGd5gRr4s+V+BvTg45sEgX00zgHnvtek7D6A7VUetmfNK8B5t9YhgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30811606A31F
	for <v9fs@lists.linux.dev>; Tue, 29 Dec 2026 06:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.038082-0.0157621-0.946156;FP=932595999384864402|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kYLkG-8_1798524028;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kYLkG-8_1798524028 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 14:00:29 +0800
Date: Tue, 29 Dec 2026 14:00:22 +0800
Subject: Re: [PATCH] 9p/trans_virtio: refuse hibernation in the virtio transport
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b334c77+42b774+vger.kernel.org+wangxiaolei01@kaihong.com>
In-Reply-To: <179849241433.2435140.9442960456236724079@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.e7e74508.16e9.42bc.94c3.631cf942b7cd@feishu.cn>
To: <netdev-bot+sashiko@kernel.org>
Cc: <ericvh@kernel.org>, <lucho@ionkov.net>, <asmadeus@codewreck.org>, 
	<linux_oss@crudebyte.com>, <simon.horman@corigine.com>, 
	<v9fs@lists.linux.dev>, <netdev@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <kuba@kernel.org>
References: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
	<179849241433.2435140.9442960456236724079@kernel.org>


> From: netdev-bot+sashiko@kernel.org
> Date:=C2=A0 Tue, Dec 29, 2026, 05:13
> Subject:=C2=A0 Re: [PATCH] 9p/trans_virtio: refuse hibernation in the vir=
tio transport
> To: <wangxiaolei01@kaihong.com>
> Cc: <ericvh@kernel.org>, <lucho@ionkov.net>, <asmadeus@codewreck.org>, <l=
inux_oss@crudebyte.com>, <simon.horman@corigine.com>, <v9fs@lists.linux.dev=
>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <kuba@kernel.o=
rg>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>=C2=A0
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 2
>=C2=A0
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=C2=A0
> - [High] An idle 9p channel (probed but not mounted) is left with a dead
> =C2=A0 virtqueue after any suspend/resume, and the first mount on it hang=
s=E2=80=A6
You have a point =E2=80=94 would it be better to just refuse outright?

> - [Medium] The commit message does not match what the patch does in this
> =C2=A0 tree.
Will fix in v2.
> - [Medium] p9_virtio_freeze() has a check-then-act race with
> =C2=A0 p9_virtio_create() when CONFIG_SUSPEND_FREEZER=3Dn.
v2 drops the chan->inuse test together with the idle path
> - [Low] The commit fixes a user-visible bug, where every access to a
> =C2=A0 virtio 9p mount hangs after suspend/resume on a default QEMU=E2=80=
=A6
Will fix in v2.
> - [Low] The new pr_warn() in p9_virtio_freeze() hardcodes a '9pnet-
> =C2=A0 virtio: ' prefix although the file already defines pr_fmt as=E2=80=
=A6
Will fix in v2.

Thanks,
Xiaolei

pw-bot: cr

>=C2=A0
> --
>=C2=A0
> 9p/trans_virtio: refuse hibernation in the virtio transport
>=C2=A0
> This commit adds freeze and restore callbacks to the 9p virtio transport.
> The freeze callback returns -EOPNOTSUPP when a client is attached to the
> channel, and lets the transition proceed when the channel is idle. The
> restore callback is an empty stub that returns 0.
>=C2=A0
> > 9p/trans_virtio: refuse hibernation in the virtio transport
>=C2=A0
> [ ... ]
>=C2=A0
> > For s2idle and S3 the hang comes from the device being reset on resume.
> > QEMU can advertise No_Soft_Reset in the PCI PM capability, and with
> > x-pcie-pm-no-soft-reset=3Don the virtio PCI layer skips the reset, so t=
he
> > s2idle and S3 paths never call into the driver at all: the filesystem
> > keeps working across the suspend without any help from 9p.
>=C2=A0
> [ ... ]
>=C2=A0
> > Since No_Soft_Reset already makes s2idle and S3 work with no driver
> > involvement, there is no reason to build a second recovery mechanism fo=
r
> > the remaining S4 case alone.
>=C2=A0
> [Severity: Medium]
> Is this description accurate for the tree the patch applies to? Nothing
> under drivers/virtio/ appears to handle No_Soft_Reset here.
>=C2=A0
> In drivers/virtio/virtio_pci_common.c, virtio_pci_pm_ops uses one pair of
> callbacks for every system sleep state:
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 SET_SYSTEM_SLEEP_PM_OPS(virtio_pci_freeze, vi=
rtio_pci_restore)
>=C2=A0
> so s2idle, S3 and S4 all seem to reach the new callback:
>=C2=A0
> virtio_pci_freeze()
> =C2=A0 virtio_device_freeze()
> =C2=A0 =C2=A0 p9_virtio_freeze()
>=C2=A0
> p9_virtio_freeze() in net/9p/trans_virtio.c only checks chan->inuse, so w=
ith
> a 9p filesystem mounted, wouldn't all three now fail with -EOPNOTSUPP
> regardless of the x-pcie-pm-no-soft-reset setting?
>=C2=A0
> virtio_mmio_pm_ops in drivers/virtio/virtio_mmio.c is wired up the same w=
ay,
> and virtio-mmio has no PCI PM capability at all.
>=C2=A0
> If this depends on No_Soft_Reset support in virtio-pci, could that be pre=
sent
> first and named as a prerequisite? Otherwise, could the subject and body =
say
> that every system sleep state is refused while 9p is mounted?
>=C2=A0
> > Without a ->freeze callback virtio_device_freeze() succeeds, the system
> > goes to sleep and the damage only shows up after resume. =C2=A0Refuse t=
he
> > transition explicitly instead.
> >
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
>=C2=A0
> [Severity: Low]
> This isn't a bug in the code, but should there be a Fixes: tag here? The
> message describes a user-visible hang on virtio 9p mounts after
> suspend/resume on a default QEMU configuration, and Signed-off-by is the =
only
> trailer.
>=C2=A0
> If the change relies on virtio-pci No_Soft_Reset support, could that
> prerequisite also be named for anyone backporting this?
>=C2=A0
> > diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> > index e757f06013043..de08a3228db8f 100644
> > --- a/net/9p/trans_virtio.c
> > +++ b/net/9p/trans_virtio.c
> > @@ -764,8 +764,29 @@ static void p9_virtio_remove(struct virtio_device =
*vdev)
>=C2=A0
> [ ... ]
>=C2=A0
> > +#ifdef CONFIG_PM_SLEEP
> > +static int p9_virtio_freeze(struct virtio_device *vdev)
> > +{
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0struct virtio_chan *chan =3D vdev->priv;
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0int ret =3D 0;
> > +
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0mutex_lock(&virtio_9p_lock);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0if (chan->inuse) {
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pr_warn("9pnet=
-virtio: suspend/resume not yet supported\n");
>=C2=A0
> [Severity: Low]
> This isn't a functional bug, but does the prefix get printed twice here?
> net/9p/trans_virtio.c already has:
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>=C2=A0
> so when p9_virtio_freeze() refuses a suspend with a 9p filesystem mounted=
,
> the message would come out as:
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 9pnet_virtio: 9pnet-virtio: suspend/resume no=
t yet supported
>=C2=A0
> It also doesn't say which device or mount tag blocked the suspend. Could =
the
> literal prefix be dropped, or could this be dev_warn(&vdev->dev, ...) so =
the
> device is identified?
>=C2=A0
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -EOPNO=
TSUPP;
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0mutex_unlock(&virtio_9p_lock);
> > +
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;
>=C2=A0
> [Severity: Medium]
> Can a mount attach to the channel after p9_virtio_freeze() drops
> virtio_9p_lock here? The idle check passes and 0 is returned, but nothing
> records that the channel is now frozen.
>=C2=A0
> With CONFIG_SUSPEND_FREEZER=3Dn, suspend_freeze_processes() is a stub tha=
t
> returns 0, so userspace keeps running during device suspend:
>=C2=A0
> CPU1
> p9_virtio_freeze()
> =C2=A0 =C2=A0chan->inuse is false
> =C2=A0 =C2=A0mutex_unlock(&virtio_9p_lock);
> =C2=A0 =C2=A0return 0;
>=C2=A0
> CPU2
> p9_virtio_create()
> =C2=A0 =C2=A0mutex_lock(&virtio_9p_lock);
> =C2=A0 =C2=A0if (!chan->inuse) {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chan->inuse =3D true;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0found =3D 1;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;
> =C2=A0 =C2=A0}
>=C2=A0
> CPU2 then sends its first request on a device that is being suspended.
> virtio_device_restore() later resets the device, so would that request be
> lost and the mount hang in p9_client_rpc()?
>=C2=A0
> With the default CONFIG_SUSPEND_FREEZER=3Dy, user tasks are frozen before
> device suspend and this doesn't occur. The option can only be disabled wh=
ere
> ARCH_WANTS_FREEZER_CONTROL or BROKEN is set, for example PowerPC with
> ADB_PMU.
>=C2=A0
> Could a per-channel frozen flag be set under virtio_9p_lock together with=
 the
> idle check, make p9_virtio_create() reject the channel while it is set, a=
nd
> be cleared once restore has rebuilt the queue?
>=C2=A0
> If freeze is changed to call del_vqs() without blocking new attachments, =
the
> same window could let p9_virtio_request() use a freed virtqueue.
>=C2=A0
> > +}
> > =C2=A0
> > +static int p9_virtio_restore(struct virtio_device *vdev)
> > +{
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;
> > =C2=A0}
>=C2=A0
> [Severity: High]
> Does this leave an idle 9p channel with an unusable virtqueue after resum=
e?
>=C2=A0
> When the device is probed but not mounted, p9_virtio_freeze() returns 0
> without resetting the device or deleting the virtqueue. On resume,
> virtio_device_restore() in drivers/virtio/virtio.c does:
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 virtio_reset_device(dev);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 ...
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (drv->restore) {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D drv->rest=
ore(dev);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 ...
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* If restore didn't do it, mark device DRIVE=
R_OK ourselves. */
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!(dev->config->get_status(dev) & VIRTIO_C=
ONFIG_S_DRIVER_OK))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 virtio_device_rea=
dy(dev);
>=C2=A0
> The reset discards the queue size, ring addresses and enable state. The o=
nly
> place they are set up is p9_virtio_probe():
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 chan->vq =3D virtio_find_single_vq(vdev, req_=
done, "requests");
>=C2=A0
> Since p9_virtio_restore() returns 0 without repeating that, chan->vq stil=
l
> points at the old vring while the device has no queue configured.
>=C2=A0
> p9_virtio_create() only checks chan->inuse, so the first mount after resu=
me
> would claim this channel:
>=C2=A0
> p9_client_create()
> =C2=A0 p9_virtio_create()
> =C2=A0 p9_client_version()
> =C2=A0 =C2=A0 p9_client_rpc()
> =C2=A0 =C2=A0 =C2=A0 p9_virtio_request()
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 virtqueue_kick(chan->vq)
> =C2=A0 =C2=A0 =C2=A0 wait_event_killable()
>=C2=A0
> Would that wait ever finish? It has no timeout, and on a fatal signal the
> flush request goes to the same queue, where the P9_TFLUSH branch in
> p9_client_rpc() clears the pending signal and waits again.
>=C2=A0
> chan->inuse then stays true, so later suspends would be refused and
> p9_virtio_remove() would keep waiting for the channel to be released.
>=C2=A0
> Can an aborted suspend trigger this too? With one idle and one mounted 9p
> device, the idle one may freeze first, and it is then reset when the PM c=
ore
> unwinds after the mounted one returns -EOPNOTSUPP.
>=C2=A0
> The missing queue setup on resume predates this patch, but the new callba=
cks
> explicitly let idle channels suspend and then report a successful restore=
.
>=C2=A0
> virtio_fs also has an empty restore, but virtio_fs_freeze() always refuse=
s,
> so its stub never follows a successful freeze. virtinput_restore() rebuil=
ds
> its virtqueues and calls virtio_device_ready().
>=C2=A0
> Could freeze reset the device and delete the virtqueue, with restore call=
ing
> virtio_find_single_vq(), updating chan->vq, calling virtio_device_ready()=
 and
> propagating any error?
>=C2=A0
> --=C2=A0
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261225061236.225560-1-wangxiaolei01%40kaihong.com
>=C2=A0
