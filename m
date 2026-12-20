Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772961;
	b=XJJRK7Ik7m//j/irEnBWHGBDdgMWsWwb6JnLxu6lmqrq6avR/XdzToQoKFdSndI4sw05
	 3vPM7oyEpHpRXbmESP9bn1ot0zHORipA3Cbf0fnkQQ/Bj/8vbzTYi8N83TWwGNoJ1om1F
	 uzgcjxfDndOlDSGAS72za9zxbB680mHODZKOo97Fg8XWHgz4q2DORex4aEJiCu8bTORTg
	 /xggL5rcH3jqxLpFOej9DDm/KWQpc7LfV9rgEjmsKi9314jzoriO6F1khj+DmOLuelJ+T
	 KdgeZphvGlla43LoXDpGZowYvvoj+2pE0OzDUmgbztXzLHNl03N2+cvqvSLE5MBqC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ls90LOHF4hk8x7PnJKHjj0SiOe0jeHKczmoUgtPg0s4=;
	b=ncUPUbLCothiheduEzFJi1eIrRpol87a/O8xt88nHGKR/zN+zfG4cKjkdgUQvu9eVUh9
	 7+Nu2gvPiDmEw95I2VzQ/vspWDIxlCKXeo2/FCSWP5d97xIy3ARoloVCo6VIvfscLt1gy
	 nWScR8NxdNMzvrQsihT9QcMWWVbpBZFHX4XXV2+TDEM9AsseuyQYhf2cwqJWHF/Ilwr7f
	 IpzHF2YZ73lQCsuu+222DKwx1U0EOD3+Zq4PWE+Z36lXIrYwgnwKyUBqeeShc2vl5I7Q1
	 Eo1ntzCt7bM6DE5epEhzAF7pVYvK5STHKaQl5WRTs1AYB7R443Mwulw0BDUkZOY8XVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLBCR23R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAAA606A31A
	for <v9fs@lists.linux.dev>; Sun, 20 Dec 2026 13:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLBCR23R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7B11F000D9;
	Sun, 20 Dec 2026 13:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772961;
	bh=ls90LOHF4hk8x7PnJKHjj0SiOe0jeHKczmoUgtPg0s4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PLBCR23RnqDQ3IpjJ3FSie/eijINRlpznBbDJ3aWX+WLzaeS8XdgbNOXWuNqXSqKz
	 RnNfT37B/xhec+JK1qnVODt3VKSNDC7D+dnQadxd2TVJ7SajcL3Fcs4t1xNc6cOFJY
	 I03PLsala6dqZQsNEPfRJpIow/QjsG9Gq8w4rFJ8mbYDF41ILTLs26Q4xLzFTn4bKz
	 TDWkWonM+Age6Ybh07g96F+KsHvGkBFkTZRzlE4U8gm147EVkRhXP1vkg5n+XAvKp2
	 fBFoH+VD7zmX8Rh5kNIXFNel3YMw/XVeRZxpGiKwEyl7iJm2WacFLQVouw3eb91L0E
	 /u9SweAtAEf/Q==
Message-ID: <sashiko-outbox-280366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <tencent_F6F7677C9ABAE99780CAE98DFFBB722CD80A@qq.com>
References: <tencent_F6F7677C9ABAE99780CAE98DFFBB722CD80A@qq.com>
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
Date: Sun, 20 Dec 2026 13:22:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/9p/usbg: NULL dereference of in_req in usb9pfs_clear_tx()
- [High] net/9p/usbg: chained assignment zeroes req in
  usb9pfs_clear_tx()
--

commit 68f9261e8c0cd4c4cc232bdc3ee8289a8f86f601
Author: Syh-Xiong <1850029304@qq.com>

net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()

This commit moves the TX abort path in usb9pfs_clear_tx() under
usb9pfs->lock using captured pointers and removes the unlocked in_req
writes and client re-check.

> diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
> index 45b0ea594211c..e7815481f1404 100644
> --- a/net/9p/trans_usbg.c
> +++ b/net/9p/trans_usbg.c
> @@ -447,29 +447,22 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9=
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
> +	in_req =3D usb9pfs->in_req;
> +	req =3D in_req->context =3D NULL;
> +	if (in_req)
> +		in_req->context =3D NULL;

[Severity: High]
Can this dereference a NULL in_req before the if (in_req) check?

usb9pfs->in_req can be NULL here, for example after usb9pfs_disable()
calls disable_usb9pfs() to free and clear usb9pfs->in_req before
p9_usbg_close() runs.  Evaluating in_req->context unconditionally will
then cause a NULL pointer dereference.

> +	if (req && client) {
> +		if (!req->t_err)
> +			req->t_err =3D -ECONNRESET;
> +		p9_client_cb(client, req, REQ_STATUS_ERROR);
> +	}

[Severity: High]
Does the chained assignment req =3D in_req->context =3D NULL always set req
to NULL, making this abort block unreachable?

Assignment is right-associative, so in_req->context is cleared first and
req is always NULL.  An in-flight request never gets p9_client_cb(),
leaving waiters hung on req->wq and leaking the p9_req_t reference from
usb9pfs_transmit().

Capturing req inside the if (in_req) check before clearing
in_req->context would fix both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_F6F7677C9AB=
AE99780CAE98DFFBB722CD80A@qq.com?part=3D1
