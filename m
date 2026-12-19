Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670731;
	b=PvS03mlc16tQUoLcxvLhF+b+c7sfD/wQijKCKoFc/iH6DHooj/HrDuwcvqYtVTqBrIvj
	 X4qEMom5b4A/SZREP86zBlzYQbDGIKt6p+dixCFvfqZi/7Ajx1rnJez2rDhWEzbDkhQk2
	 PGhy3ND00Vyg3LD+4fsx0yPZG1AUGoIJ+k2WRkRNO03Ws3hOAATGNyRZ2ZPHy7pRKkz65
	 wrqgW03bLhYu9Y5zfTpD7VJ4ttz91c8xwrKBrZiPgjTJcUqPT4IHamOIBU/Uf99VcwJX7
	 OsdKIbdZQGQWDBkaJaZ2ZiSnI17uVCjBEHcghm+4dx8oOuTWdDEJwpDHov4bDzuJ0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YpyVuY8mXoY7BAI81pSUx1Wtbn9BTvSAR+qKxsbOzB0=;
	b=nzW4nZGn7KrwOSS9AWtdX4xN5Gy7DszXdegbfXFkEkXB8CyMJGrE+4/Xu6IAIItV4bMR
	 kY7N+9ayGmQPoPVz+jLP5YuZSnGsXVA8ypwDksR7X3qmxLiY3B+vsjdufOwuJodCOB4ai
	 Eoe3otjP2Na79Lj4V9CLr7uFvA8i/57YFE2QwcBSTb57czXOHhiOuCg8dtdwXuC11pCAB
	 +O2x1CYpqx18zaoveEqEwyv0a54hzo5OVZchaoOldSkQ1dTvPYxQgNxgEM1Ec0VuAm0LK
	 9FZAQ18e4zO82Z3HrGjfqoTlyodScgch9ESl+bmJH2W888/rypmwIXaO8XzKD3N0TSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSKUHdg+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673DD606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 08:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSKUHdg+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA2F1F000D9;
	Sat, 19 Dec 2026 08:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670731;
	bh=YpyVuY8mXoY7BAI81pSUx1Wtbn9BTvSAR+qKxsbOzB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSKUHdg+WQAcSrK9fMh3RNRVYYD6ukKJdcr3+uXpOL2gr0zkRbLpikCuxSNR98UrI
	 ldg2UmSo2QM0GE5xUhoFTxVBwR9/694R3W/pZs1PKCPI4bsDbDTDJBvgwRdT3Qh794
	 YJ928Y124tXwcFlLSs5iNHkbJ04ZTdzSOOyJtQhtKivrKBnuXl+zVT5g89LVxLXFqW
	 P07siXtOQIielOa2AmyZvrnvF+reX/Q5isxStuTTSNb3yXbfttsoLnZxXUi9d9M+UA
	 Ik5WnWhAuq4v/77xAnQ4IBKPp/yRL9vvjXejF6o970Hiq5BWfe7wVX2dbPkAeCnGYv
	 kfNYqvzyW5PHg==
Message-ID: <sashiko-outbox-279245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <tencent_82655C4717B2FBBF3E31DD784BA2E456C609@qq.com>
References: <tencent_82655C4717B2FBBF3E31DD784BA2E456C609@qq.com>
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
Date: Sat, 19 Dec 2026 08:58:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/9p: missing client check in usb9pfs_transmit() leaks
  p9_req_t and tag
- [Medium] net/9p: unlocked complete_all() on send races with
  p9_usbg_create()
--

commit c11c2a56622ab4b76b076defb07253a9fa7b9883
Author: Syh-Xiong <1850029304@qq.com>

net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()

This patch moves the client and request handling in usb9pfs_clear_tx()
under usb9pfs->lock, disables both endpoints before aborting pending TX
requests, and protects in_req/out_req updates and RX queueing with
usb9pfs->lock.

> diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
> index 45b0ea594211c..96cfcaf2cf192 100644
> --- a/net/9p/trans_usbg.c
> +++ b/net/9p/trans_usbg.c

[ ... ]

> @@ -428,11 +447,12 @@ static int p9_usbg_create(struct p9_client *client,=
 struct fs_context *fc)
>  		return -EINVAL;
> =20
>  	client->trans =3D (void *)usb9pfs;
> +	reinit_completion(&usb9pfs->send);
> +	spin_lock_irq(&usb9pfs->lock);
>  	if (!usb9pfs->in_req)
>  		client->status =3D Disconnected;
>  	else
>  		client->status =3D Connected;
> -	spin_lock_irq(&usb9pfs->lock);
>  	usb9pfs->client =3D client;
>  	spin_unlock_irq(&usb9pfs->lock);
> =20
> @@ -448,28 +468,24 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9=
pfs)
>  	struct p9_client *client;
>  	struct p9_req_t *req;
>  	unsigned long flags;
> +	bool pending;
> =20
>  	spin_lock_irqsave(&usb9pfs->lock, flags);
>  	client =3D usb9pfs->client;
>  	usb9pfs->client =3D NULL;
>  	req =3D usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
> +	pending =3D !!req;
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
> +	if (pending)
> +		complete_all(&usb9pfs->send);
>  }

[Severity: Medium]
Can calling complete_all(&usb9pfs->send) after releasing usb9pfs->lock
latch usb9pfs->send.done to UINT_MAX on a newly mounted client?

usb9pfs_disable() runs from gadget disconnect context without holding
usb9pfs_lock, so it can race with unmount and remount:

CPU0 (gadget disconnect)             CPU1 (unmount / remount)
usb9pfs_disable()
  ...
  usb9pfs_clear_tx()
    spin_lock_irqsave(&usb9pfs->lock)
    usb9pfs->client =3D NULL
    pending =3D true
    in_req->context =3D NULL
    p9_client_cb(...)
    spin_unlock_irqrestore(...)
                                     p9_usbg_close(client1)
                                       ...
                                       dev->inuse =3D false
                                     (host re-enables gadget)
                                     p9_usbg_create(client2)
                                       reinit_completion(&usb9pfs->send)
                                       spin_lock_irq(&usb9pfs->lock)
                                       usb9pfs->client =3D client2
                                       spin_unlock_irq(&usb9pfs->lock)
    complete_all(&usb9pfs->send)     <-- latches send.done =3D UINT_MAX

Because wait_for_completion_killable() never decrements UINT_MAX, every
p9_usbg_request() on client2 will skip waiting for usb9pfs_tx_complete()
and queue out_req while in_req is still in flight.  If RX completes before
REQ_STATUS_SENT is set, usb9pfs_rx_header() drops the response and hangs
the RPC, and usb9pfs_rx_complete() wakes the next request early so it can
clobber in_req.  The unlocked reinit_completion() in p9_usbg_create() also
has a data race with complete_all().

Moving both reinit_completion(&usb9pfs->send) and
complete_all(&usb9pfs->send) under usb9pfs->lock avoids this.

[ ... ]

> @@ -523,7 +538,15 @@ static int p9_usbg_request(struct p9_client *client,=
 struct p9_req_t *p9_req)
>  	if (ret)
>  		return ret;
> =20
> -	return usb9pfs_queue_rx(usb9pfs, usb9pfs->out_req, GFP_ATOMIC);
> +	spin_lock_irqsave(&usb9pfs->lock, flags);
> +	if (usb9pfs->client !=3D client || !usb9pfs->out_req) {
> +		spin_unlock_irqrestore(&usb9pfs->lock, flags);
> +		return -ESHUTDOWN;
> +	}
> +	ret =3D usb9pfs_queue_rx(usb9pfs, usb9pfs->out_req, GFP_ATOMIC);
> +	spin_unlock_irqrestore(&usb9pfs->lock, flags);
> +
> +	return ret;
>  }

[Severity: Medium]
Can usb9pfs_transmit() still queue a TX request and leak p9_req_t and its
tag when a disconnect and reconfigure happen before TX is submitted?

p9_usbg_request() checks client->status without holding usb9pfs->lock and
sleeps in wait_for_completion_killable(&usb9pfs->received) before calling
usb9pfs_transmit().  Unlike the RX path here, usb9pfs_transmit() only
checks for a NULL in_req and does not verify usb9pfs->client =3D=3D client:

CPU0 (p9_usbg_request)             CPU1 (gadget reset / reconfigure)
if (client->status !=3D Connected)
wait_for_completion_killable(...)
                                   usb9pfs_disable()
                                     usb9pfs->client =3D NULL
                                     free in_req/out_req
                                   usb9pfs_set_alt()
                                     alloc_requests() (in_req !=3D NULL)
usb9pfs_transmit(usb9pfs, p9_req)
  usb9pfs_queue_tx()               <-- queues TX with client =3D=3D NULL
  p9_req_get(p9_req)                   (refcount 2 -> 3)
                                   usb9pfs_tx_complete()
                                     client =3D=3D NULL -> skips p9_req_put=
()
if (usb9pfs->client !=3D client)
  return -ESHUTDOWN                <-- p9_client_rpc() puts 2 refs; 1 leaked

Because usb9pfs_tx_complete() bails out when usb9pfs->client is NULL, the
extra reference taken by usb9pfs_transmit() is never dropped, leaking
p9_req_t, its fcall buffers, and its IDR tag until p9_client_destroy().
If a prior usb9pfs_clear_tx() also left send.done at UINT_MAX,
wait_for_completion_killable(&usb9pfs->send) returns early while in_req is
still active in UDC DMA.

Passing client into usb9pfs_transmit() and rejecting the submission with
-ESHUTDOWN when usb9pfs->client !=3D client under usb9pfs->lock would close
this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_82655C4717B=
2FBBF3E31DD784BA2E456C609@qq.com?part=3D1
