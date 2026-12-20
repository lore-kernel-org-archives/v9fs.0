Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775373;
	b=wfx8PFTPhaYJBRb1L7WXCxgD4Kt9Ill/jPZ3w7ECwQe/7bZjsmAPRuzRC+Jqm2Lq1fFm
	 9E1rCglr06bWNHuFmGd4Gn+D+FfAk5jYm6OEd/OCelR4FVwJ1nPpLozuAff1sQ81W9r74
	 32F6UMZnEHvxQ1D7hsexM4/IxlqPoltXBlpKmtGySjPgRoobOyhN3LjeZnN2w4g6dritl
	 B5Pw+8wZQEf7kY1ZHqDJcoG6RF6vihZe96Ic7r0yh9Sfk5dMt4rTajXBObcH41AOI4a4U
	 38OYCpFCRPzb2VZKbljmrgL8QxIUByRdaLVRU59cMlrASsZa+m6eQ0swg/T4Gj2u+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JTT3H3MxFk4G8ExeBgnX1TK3/aBYRl7lIhPvfI9mun0=;
	b=osYx2TOrTRV330aYHH0Sqa0pkkrTnXYiY6iu2pf5oDBY9QNc+Kr08QHWzFXkzSEgot0e
	 4/qbIvqC4el1rrUCpwPxRkZw6aRHXEhjt+Ecm/PFZo5QAiMqWnp7zIkBZsGrcPQkpWWG9
	 e8Av7qkPrx9Wgun1nCOolK+ZNnmlEgr94Czk0rCFNwWXoOOybTo8ww0Tvc8LsQgpgwhPC
	 Uygw6sUasFc+FIjqzIhJKFNx7/Njp9VRXMpdcP+zA01WZootzlvLcfm0u85704mUWX3Bd
	 gWRAUZVouwgf6E1tiOlvtvcESLw8G88dlN+Dwd4WEWD5kTD5jItucATiXNZr+XRpqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFmVDko4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5804606A31A
	for <v9fs@lists.linux.dev>; Sun, 20 Dec 2026 14:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFmVDko4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0B41F000D9;
	Sun, 20 Dec 2026 14:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775373;
	bh=JTT3H3MxFk4G8ExeBgnX1TK3/aBYRl7lIhPvfI9mun0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFmVDko4XKgl8U9EW0VyHFbdhJcs1ZBFv+ufZj3gOzDF6cuyYLY6Ypqe8HEZk1zqZ
	 puEXKMnJcG9JFyLcNfYfJFVzVpCL67PxOPw5qURQJcZEjmepWodQFEI3rIFXoi5Wrk
	 dhHvGhQ06pTEYZPNghZho658Rf1/PXWzq+vMnPGPEGphbqwOpAn87jowF2tWXK33Ql
	 itNuV/H3Y0A7NFq9L3G+sEdOY6BlE5Xk+Cto00c9AMC0aZg+L+zk0NNxjAHiO9vkUA
	 jbhw7B7efU1isgjNz0t7A69clZo5N3VAIzAXCRXAdrkWH0wBtooe54BWCy+/aJXOOr
	 Jxp6QzMdMk14w==
Message-ID: <sashiko-outbox-280411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <tencent_6E869CEF38A9EBDA4240BFFDA7899B4A4906@qq.com>
References: <tencent_6E869CEF38A9EBDA4240BFFDA7899B4A4906@qq.com>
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
Date: Sun, 20 Dec 2026 14:02:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/9p: UAF of in_req in usb9pfs_clear_tx() vs unlocked
  disable_usb9pfs()
- [High] net/9p: DMA UAF of tc.sdata in usb9pfs_clear_tx() before in_ep
  disable
--

commit 6bc2de184d19d88a770c5afd59bef0f90ac86f44
Author: Syh-Xiong <1850029304@qq.com>

net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()

This commit keeps the TX abort path in usb9pfs_clear_tx() under
usb9pfs->lock, snapshots in_req->context before clearing it, and removes
the unlocked in_req writes and client re-check.

> diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
> index 45b0ea594211c..0248aa83f9547 100644
> --- a/net/9p/trans_usbg.c
> +++ b/net/9p/trans_usbg.c
> @@ -447,29 +447,26 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9=
pfs)
>  {
>  	struct p9_client *client;
>  	struct p9_req_t *req;
> +	struct usb_request *in_req;
>  	unsigned long flags;
> =20
>  	spin_lock_irqsave(&usb9pfs->lock, flags);
>  	client =3D usb9pfs->client;
>  	usb9pfs->client =3D NULL;
> -	req =3D usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
> -	if (usb9pfs->in_req)
> -		usb9pfs->in_req->context =3D NULL;
> -	spin_unlock_irqrestore(&usb9pfs->lock, flags);
> -
> -	if (!req || !client)
> -		return;
> -
> -	usb9pfs->in_req->context =3D NULL;
> -
> -	if (!usb9pfs->client)
> -		return;
> -
> -	if (!req->t_err)
> -		req->t_err =3D -ECONNRESET;
> +	in_req =3D usb9pfs->in_req;
> +	if (in_req) {
> +		req =3D in_req->context;
> +		in_req->context =3D NULL;
> +	} else {
> +		req =3D NULL;
> +	}

[Severity: High]
Does holding usb9pfs->lock here actually prevent a use-after-free on
in_req?

disable_usb9pfs() never takes usb9pfs->lock, and it frees
usb9pfs->in_req via usb_ep_free_request() before setting
usb9pfs->in_req =3D NULL.  Because p9_usbg_close() runs in process context
without cdev->lock while usb9pfs_disable() runs from reset_config()
under cdev->lock, the two paths can race:

CPU0                                CPU1
p9_usbg_close()                     usb9pfs_disable()
  usb9pfs_clear_tx()
  disable_usb9pfs()
    usb_ep_free_request(..., in_req)
                                      usb9pfs_clear_tx()
                                        spin_lock_irqsave(&usb9pfs->lock)
                                        in_req =3D usb9pfs->in_req;
                                        req =3D in_req->context;
                                          <-- use-after-free
                                        in_req->context =3D NULL;
    usb9pfs->in_req =3D NULL;

This reads and writes freed slab memory in usb9pfs_clear_tx(), defeating
the fix.  disable_usb9pfs() should detach usb9pfs->in_req (and out_req)
into local pointers and clear the fields under usb9pfs->lock before
freeing them.

> =20
> -	p9_client_cb(client, req, REQ_STATUS_ERROR);
> -	usb9pfs->in_req->context =3D NULL;
> +	if (req && client) {
> +		if (!req->t_err)
> +			req->t_err =3D -ECONNRESET;
> +		p9_client_cb(client, req, REQ_STATUS_ERROR);
> +	}
> +	spin_unlock_irqrestore(&usb9pfs->lock, flags);

[Severity: High]
Can calling p9_client_cb() here free req->tc.sdata while in_req is still
queued and DMA-mapped on usb9pfs->in_ep?

usb9pfs_queue_tx() points in_req->buf directly at p9_tx_req->tc.sdata
and submits in_req to in_ep.  If the task waiting in p9_usbg_request()
receives SIGKILL, it returns -ERESTARTSYS without dequeuing in_req, and
p9_client_rpc() drops two references via p9_req_put(), leaving only the
reference owned by in_req->context.

Both p9_usbg_close() and usb9pfs_disable() call usb9pfs_clear_tx()
before disable_usb9pfs() disables in_ep.  With the dead client re-check
removed, p9_client_cb() -> p9_req_put() now drops that last reference
and p9_fcall_fini() frees req->tc.sdata while UDC hardware still has
in_req->buf active and DMA-mapped, risking DMA/IOMMU faults or leaking
reallocated slab memory over USB.

in_ep should be disabled (or in_req dequeued) before usb9pfs_clear_tx()
releases the p9_req_t reference backing in_req->buf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_6E869CEF38A=
9EBDA4240BFFDA7899B4A4906@qq.com?part=3D1
