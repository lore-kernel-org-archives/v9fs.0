Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605605;
	b=wVuE7XA+vk6/cNFtmXv+5+k1foMdaVD+zvURNOFmUQDzKhOloyrvxy28eqfFNn+us/QC
	 2hI5/Fqv3+mYU97rJQJrEWE0pM7LeUZoCyEERuGNbEB+YgL6gxl4JVlSCvSVqFuXHRnMK
	 xIXMG/zBxGi2ZOO3Ne+RK3t6VfS2M/dtzOmbN7jnk3KjHfgWtw4edw0vAaqqogmY3CSTe
	 UyeOopLwypMCCwr15Q2HurKzMl19iomcreF2/HYJuTtfk2chGhT54XNpKmrjuOQ4IXIAx
	 aKmqB3wM+swWnwXcdeCma39ze9bJIUSYLkSdycuMR35QCBvyBw9ivot5BPA1PileRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VbkGqHE5U9+Pl8F+rJAl6vNOfnR2/7Qu7QhyxQje/6s=;
	b=nomeZe68AaCEZtuRqfgg0l5SbJ4By72Tu50pkIMsJ5tP6re3L1utQb8J1AM6VQDnQmuk
	 rvMGRCncH8o4o115ZI3GXVDw04wRqt6xsrKmy04CYBwheijduGFvOssCiqkuLZvapyiY0
	 6V+GV2wJurwyqlkhqVXaDA+NFbPDA1H4v8PlQPMJgH//c7Ofp3AH/cTzBC3Si0nzsb3gK
	 YCxNvhDEoxfJAVcNNN35IRYOpX9jDgPyx97kOTF1NPkj2NULaHK8vkACxyY3WwQ4Z8Kdy
	 wByJAsBqQBjSDagloKEhSr58GzZg3cu46t3ZkYbEWXtMPolLG5aCVrbrpyuhFbO6eFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Z1aG4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45619606A336
	for <v9fs@lists.linux.dev>; Fri, 18 Dec 2026 14:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Z1aG4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CEF1F000DD;
	Fri, 18 Dec 2026 14:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605604;
	bh=VbkGqHE5U9+Pl8F+rJAl6vNOfnR2/7Qu7QhyxQje/6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1Z1aG4i7uBNpE2jlVvPb8Q1XSPT8phwaoqRs6tCkxujGhn9r74JusTcv4GrxRHEU
	 +B+z0oe+RSbz8rEFqfUHR+dyY/98Ksql5n0ZwImeoiSqQGkGBHBJYoDKP8X6kESPzS
	 JiA59bRP5qJRGIabHvUrNqjzLpDWAyyA2re3fOp1I7WZgptZ1btCSY/ZG6Lp29B8xR
	 DbKMVgcIzNbBJadA/X8wwi3aQMs3YRvD3vH3eBo/jNR9VLDBVPqD9V/FztFzVb1J/Y
	 Z4t6rB1/3zHkMNmBBgEos/nBciuRZcDRDjxwJwl8mVzeCcP7Ei5I18X9SqDop02P5o
	 sNsidD834/U0Q==
Message-ID: <sashiko-outbox-277967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <tencent_97ED3E13DC524AE0E578C6355C0F16E6FB09@qq.com>
References: <tencent_97ED3E13DC524AE0E578C6355C0F16E6FB09@qq.com>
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
Date: Fri, 18 Dec 2026 14:53:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/9p/usbg: usb9pfs_clear_tx() frees DMA buffer before
  disable_ep() and hangs
--

commit 00542f808b1b06a58428b61b35266a319d1d75bf
Author: Syh-Xiong <1850029304@qq.com>

net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()

This commit moves the request cleanup and p9_client_cb() call in
usb9pfs_clear_tx() under usb9pfs->lock, drops the unlocked client check
and context writes, and protects in_req and out_req publication and
teardown with usb9pfs->lock.

> diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
> index 45b0ea594211c..ed0cc927d663c 100644
> --- a/net/9p/trans_usbg.c
> +++ b/net/9p/trans_usbg.c

[ ... ]

> @@ -455,21 +470,13 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9=
pfs)
>  	req =3D usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
>  	if (usb9pfs->in_req)
>  		usb9pfs->in_req->context =3D NULL;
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
> +	if (req && client) {
> +		if (!req->t_err)
> +			req->t_err =3D -ECONNRESET;
> +		p9_client_cb(client, req, REQ_STATUS_ERROR);
> +	}
> =20
> -	p9_client_cb(client, req, REQ_STATUS_ERROR);
> -	usb9pfs->in_req->context =3D NULL;
> +	spin_unlock_irqrestore(&usb9pfs->lock, flags);
>  }

[Severity: High]
Can calling p9_client_cb() here free req->tc.sdata while in_req is still
queued for UDC DMA?

Before this change, the unlocked !usb9pfs->client check prevented
p9_client_cb() from running after usb9pfs->client was cleared.  Now that
it runs, both p9_usbg_close() and usb9pfs_disable() call
usb9pfs_clear_tx() before disable_usb9pfs() disables in_ep.

usb9pfs_queue_tx() points in_req->buf directly at p9_tx_req->tc.sdata.
If a task waiting on usb9pfs->send in p9_usbg_request() is killed, it
returns -ERESTARTSYS while in_req is still queued, and p9_client_rpc()
drops two references, leaving only the reference in in_req->context.

When usb9pfs_clear_tx() then runs before disable_ep(), it clears
in_req->context while the UDC still owns in_req and calls
p9_client_cb() -> p9_req_put().  That drops the final reference and
frees req->tc.sdata while DMA is still active on in_req->buf.

This ordering also causes two other issues:

For a non-killed caller waiting on usb9pfs->send in p9_usbg_request(),
p9_client_cb() wakes req->wq but not usb9pfs->send.  When disable_ep()
cancels in_req, usb9pfs_tx_complete() returns early without completing
usb9pfs->send, and reinit_completion() runs while the thread stays hung.

If in_req completes with status 0 between usb9pfs_clear_tx() and
disable_ep(), usb9pfs_tx_complete() skips p9_req_put() and completes
usb9pfs->send.  If usb9pfs_queue_rx() succeeds before out_ep stops,
p9_usbg_request() returns 0 and leaks p9_req_t and its IDR tag.

Disabling in_ep before detaching in_req->context and calling
p9_client_cb(), and waking any waiter on usb9pfs->send before
reinit_completion(), would avoid these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_97ED3E13DC5=
24AE0E578C6355C0F16E6FB09@qq.com?part=3D1
