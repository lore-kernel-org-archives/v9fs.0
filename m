Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265617;
	b=t31wErdCTexkd8Yesgiw6ZkfEh0xA4zqp0nGe8u1TJVbG18+n8QrRq2/VhZLwzMObZQi
	 R4DWSVkkMl60d6MFz1B0HDm7xPxo6PChMvbQwul4IsTpS3+5SAMpY2M22dOzsOwHgXn5T
	 l+y/EYDLnLL1SLz/76qtKFGHtKqExLK9d9fkiygMtiVFqUlEZ8MvFdgJbQ2GIe2Hugt0j
	 wUk/i27FiJ2to8xprryLcsz3Ml9aEThbDdmC6jAokY5FGaKFJLyhrpaBOoxVl33O4ITuK
	 1E14qVZ8ie9XI9b+xVXQiMa6lIWAoBqfXBH/NGQaxleYWtMLu8REBi15vgnRVJK3aUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oMAGnJt4zziHRADTcDEthnK2IfXvEON06m/hzS79X8E=;
	b=sEoPPcsYl228SzoT9ihrDRUoKTSDOxIQIcxBskgbgCRxTG6ZDpBYIL71CnthC1P8ad13
	 fhRe4+gpeLc+aUFLGjMKLVYdXj35PNkUiUnvQZjys9Se94lpn9QYahpfdTUF9ltJZlY3a
	 jLnQsvmL91PEfBLEgv+3wJSiz69UNyN3Lk3j81Z9oJcPBo72+0GE77tzH66soM49D14Hn
	 Q9bhOkcpCRkZe0hBLhLBgewXHRYgfRlAnKB4k0PbvrlO1GVKQn+CtiwSwdzsHJCIibhJR
	 uBAq7kEa2gf/vZlqGqQ1SVNh1zNNdQVnb1wn20BGS3lqLzjTTtV6XOrixVIK3M6PWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c4Au/9Gu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA29606A31A
	for <v9fs@lists.linux.dev>; Sat, 26 Dec 2026 06:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4Au/9Gu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30C51F000D9;
	Sat, 26 Dec 2026 06:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265617;
	bh=oMAGnJt4zziHRADTcDEthnK2IfXvEON06m/hzS79X8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4Au/9GuPXpDOgHvC9Yx0JkZekkfOtgbQrXYxygON4S4Ilgjyx4gF7l3Xh+s/upt1
	 Tpesz7MXRLYAMu5z62duSFv6u0WdZ2Q1pX3Xi+DU5SDtzzBF8ayOg3fnq+g5YJX/6j
	 y9AOguJcaJuK81UOe7ZklCb0Da2exT/jhUo/+SvYw5jG0Q422/9uh4Cu2GrsAbVbSi
	 FeJC9S0PXnCaGp9epK3GoBXKXYAK9SjLuvC0Q9v6+ArphBJlRUfyB2i2yXLCIl6IvW
	 FTo0DXgxsJmlhCkVQFsSWIG3ltOeKLfe12toaTcS2QGiEC1v2SYdOymx22gR3szw8q
	 cbNrnA7OeXA3w==
Message-ID: <sashiko-outbox-288698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/trans_virtio: refuse hibernation in the virtio
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
References: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 06:13:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] 9p/trans_virtio: freeze/restore leaves unused channels
  unconfigured
- [Medium] 9p/trans_virtio: channel stays on virtio_chan_list on restore
  failure
- [Low] 9p/trans_virtio: duplicate module prefix in p9_virtio_freeze()
  pr_warn()
--

commit 8c86ca0b98bead5d36a957ae4378fe5e53e4f6c1
Author: Xiaolei Wang <wangxiaolei01@kaihong.com>

9p/trans_virtio: refuse hibernation in the virtio transport

This commit adds freeze and restore callbacks to the 9p virtio driver so
that suspend and hibernation fail with -EOPNOTSUPP when a channel is in
use and succeed when it is idle.

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf673..7ba421c89bec8 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c
> @@ -773,8 +773,29 @@ static void p9_virtio_remove(struct virtio_device *v=
dev)
>  	kfree(chan->tag);
>  	kfree(chan->vc_wq);
>  	kfree(chan);
> +}
> +
> +#ifdef CONFIG_PM_SLEEP
> +static int p9_virtio_freeze(struct virtio_device *vdev)
> +{
> +	struct virtio_chan *chan =3D vdev->priv;
> +	int ret =3D 0;
> +
> +	mutex_lock(&virtio_9p_lock);
> +	if (chan->inuse) {
> +		pr_warn("9pnet-virtio: suspend/resume not yet supported\n");

[Severity: Low]
Does this duplicate the module prefix in the log message?  Because this
file defines pr_fmt(fmt) as KBUILD_MODNAME ": " fmt, this prints
"9pnet_virtio: 9pnet-virtio: suspend/resume not yet supported".  Dropping
the hardcoded prefix or using dev_warn(&vdev->dev, ...) would avoid it.

> +		ret =3D -EOPNOTSUPP;
> +	}
> +	mutex_unlock(&virtio_9p_lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can a subsequent mount claim a disabled or failed device if restore fails
after p9_virtio_freeze() returns 0?

p9_virtio_freeze() leaves chan on virtio_chan_list with chan->inuse false.
If restore fails (for example, pci_enable_device() in virtio_pci_restore()
or virtio_features_ok() in virtio_device_restore_priv()), the device stays
disabled or VIRTIO_CONFIG_S_FAILED without calling p9_virtio_remove().

The PM core still resumes userspace, so p9_virtio_create() can bind a new
client to chan and submit requests to a disabled or torn-down device.

Unlinking chan with list_del_init(&chan->chan_list) in p9_virtio_freeze()
(and using list_del_init() in p9_virtio_remove()) and re-adding it in
p9_virtio_restore() after virtqueue setup succeeds would avoid this.

> =20
> +static int p9_virtio_restore(struct virtio_device *vdev)
> +{
> +	return 0;
>  }
> +#endif

[Severity: High]
Does returning 0 from p9_virtio_freeze() and p9_virtio_restore() without
tearing down and recreating chan->vq break unused channels across suspend
and hibernation?

When chan->inuse is false, p9_virtio_freeze() returns 0 without calling
virtio_reset_device(vdev) or vdev->config->del_vqs(vdev), leaving active
DMA rings and IRQ/MSI-X allocations live across pci_disable_device().

On resume or hibernation restore, virtio_device_restore_priv() resets the
device (wiping device-side virtqueue state), calls p9_virtio_restore(),
and marks the device ready with no virtqueues configured.  Any later 9p
mount on chan then hangs indefinitely waiting on its Tversion request.

Resetting the device and calling vdev->config->del_vqs(vdev) in
p9_virtio_freeze(), then recreating chan->vq via virtio_find_single_vq(),
resetting chan->ring_bufs_avail =3D 1, and calling virtio_device_ready(vdev)
in p9_virtio_restore() would restore unused channels cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225061236.2255=
60-1-wangxiaolei01@kaihong.com?part=3D1
