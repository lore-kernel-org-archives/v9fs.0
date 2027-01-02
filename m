Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888786;
	b=xnS7rK5WnQqnWbxMbJmWPCIEmw8t1TQRd+WU4Dw2LelKEj8Zvdw/xblQETdMQVPGptMj
	 +Px7htzDjMLDoCQnAvi7dRuk/LuA7mAxKMIVslii+yLBZD5L++1yoKj8NpiBIhBkJvUcG
	 tYHeGFjAIpRdDvS4F9hzALxbyB0P1w85/Jq/GI37XzAvHwqZd+yWULgvjDBflhus34Wkd
	 MBH8sPh3dhjxN9RQjUL+AOtkRgWw/0PtYiiYm/zYGAwleAlzHwLq9Y6u4zGXilJXmIfUK
	 e+IemwNRMKCrOZp5uzmmfFXdfulvrSjHwW+9QEKDuF9KBd3wX4sO39AZKwmB2TTUrFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g8ji4mSDpCgYb0T/q1eQNbFtrSRaKrzFmA1XotaIizk=;
	b=jm1CP8cp9jXLkLn+Fdx68ifzGoLrlUkjmPIvFIQQbVEwiVtJUcWBj/NKnoJWl3Ki1fY3
	 kjslFRCoGt3tZmNo/odWZ+DkzE2986L69PLvnjZ3oem6XHO6XRIqQBHHt1FwnPsIirx1Y
	 ThhXZGKAJWyTrkDg+sbYCmMRlP78GGagictWqUzIEOzRAfQAcEj5HQWh7dSFUeV5G4Bk8
	 jvmwlkAnbqjt4dyZWIMPUFk9SK/wi2mctidUfDAHP09jxQSjBfZAk+wKwO4DAku/hvI2C
	 xr4jHG+nSUmQowUOmoemWEMMMA1YcmDvOXqqWw8awOBsiBGS6LYH+AtkB7tMjDwAwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkJ9E5TJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F2F606A31F
	for <v9fs@lists.linux.dev>; Sat,  2 Jan 2027 11:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkJ9E5TJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E1B1F000C4;
	Sat,  2 Jan 2027 11:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888785;
	bh=g8ji4mSDpCgYb0T/q1eQNbFtrSRaKrzFmA1XotaIizk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UkJ9E5TJFSl+YgDkvj5MzxftTt5PcsdTgo8UpHkZ6fcyqsnTnGfk7u5sNGwvkMB4f
	 g5EaTC5v/ar04D+Wl11wpTMNt/Xis9UMdWQREWXYwn//t3vA4d+2tFyoofF6f42rOz
	 dL0rJczG4PdXmMVurL8GEl7awaYFYnOKpQ7jIH/2cKxzEDiVJ0/CRw3qlYCUZL8iPq
	 vce3VJ0ydelV3IB5dcIkw8HNcEjuDApPLuyHacnqYu2R4UzMhQ8EDOg5UUcBKz/gob
	 zYoWQfTz8r9jF4llJKoceK4mhMz8YP9vROsvSvVN7qJ+UimzHHdMOZvPhAmRbrqWwt
	 Or52dBWGz0mFg==
Message-ID: <sashiko-outbox-295346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] 9p/trans_virtio: Abort suspend for mounted channels,
 restore idle ones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20270102110722.169751-2-pmenzel@molgen.mpg.de>
References: <20270102110722.169751-2-pmenzel@molgen.mpg.de>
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
Date: Sat, 02 Jan 2027 11:19:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] 9p: leak of DMA mappings and indirect descriptors in
  p9_virtio_freeze()
--

commit c0fcef641c79121fd294ed75522b0449d10bf053
Author: Paul Menzel <pmenzel@molgen.mpg.de>

9p/trans_virtio: Abort suspend for mounted channels, restore idle ones

This commit adds .freeze and .restore callbacks to the virtio 9p transport
driver so suspending or hibernating returns -EBUSY for mounted channels and
resets and recreates the virtqueue for idle channels.

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf673..f8bc0279030b9 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c

[ ... ]

> @@ -776,6 +782,75 @@ static void p9_virtio_remove(struct virtio_device *v=
dev)

[ ... ]

> +static int p9_virtio_freeze(struct virtio_device *vdev)
> +{
> +	struct virtio_chan *chan =3D vdev->priv;
> +
> +	mutex_lock(&virtio_9p_lock);
> +	if (chan->inuse) {
> +		mutex_unlock(&virtio_9p_lock);
> +		dev_err(&vdev->dev,
> +			"mount tag %s in use, the device reset would lose the 9p session; unm=
ount it to suspend or hibernate\n",
> +			chan->tag);
> +		return -EBUSY;
> +	}
> +
> +	virtio_reset_device(vdev);
> +	/* There is no virtqueue, if the previous restore failed. */
> +	if (chan->vq)
> +		vdev->config->del_vqs(vdev);
> +	/* No new mounts on this channel until p9_virtio_restore(). */
> +	chan->vq =3D NULL;
> +	mutex_unlock(&virtio_9p_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this leak indirect descriptor tables and DMA mappings if unreturned
requests are still queued on chan->vq?

If a waiting RPC is killed with SIGKILL, p9_client_rpc() can exit during
P9_TFLUSH without waiting for the server to return the queued descriptors.
On unmount, p9_virtio_close() only clears chan->inuse without draining
chan->vq, while p9_tag_cleanup() frees the p9_req_t objects.

del_vqs() frees desc_state without detaching unused buffers, so leftover
indir_desc tables and DMA mappings are leaked across suspend/resume cycles,
which can exhaust SWIOTLB or IOMMU slots and trigger CONFIG_DMA_API_DEBUG
warnings.  p9_virtio_remove() has the same pre-existing omission.

Draining the queue with while (virtqueue_detach_unused_buf(chan->vq)); after
virtio_reset_device() and before del_vqs() (without dereferencing the
already-freed request pointers) would release the indirect tables and unmap
the DMA buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102110722.1697=
51-2-pmenzel@molgen.mpg.de?part=3D1
