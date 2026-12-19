Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689437;
	b=ZjbDpOc4UThcrzTGc010psLE42Fov/ljMb3DWcruEVoPnAnb7HHeDUuAeMA25VrzxxAb
	 K3f/yyGnTaYurDdl58cfZfiSNS6gSsYEjGAfum1fM4y0wKSBzJE2On3PDGOYF5zOpcDjk
	 6p3Q+NYthETAd1p1WRmM2HulPy2bzDnMnxlMui5Mx+P8n9gYCwWOZsov1ThW6i7M+x9Vv
	 olTN3/rF7Mfsadww6ZbhpXipFZ78uSCYoj8sTOjEde4H3O+T4AbF4wgk3hFsCvk92IHZO
	 ONMrGsPKDFWSA8FkkN4VShIyOrro2dTX+BcaUh0063WMdf5lECUypCrsbsoI09MuCrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RoGoQAsez9q/cmkiDQfQZkluqov+c4ljmXwzLtTHho=;
	b=glVkZrSoGecglFfwIiz9DM8nziL4xZ90fkTOzTiuONUjvalbAIJ3VHS98fiUFE/EvRD8
	 0Nah56aLFEYW2/EuT2DEOt7Fu4MqEYkOK7XQchr5cKKgqLNG4mTyK3cLvWnvTtHg+h00C
	 klmVTUQC6P1VgnhEb5dD+KY0gpKhVpodX6+LLMdON80NEQzzGBNpTEWbDlWTGYwPiPfgP
	 0w5P/crgfskWIu7vBKPzA1k6Z1vsFjqwWjgfjOTGbtyEog1Ins2S9Ha3Fqwn+i+uCtFgN
	 WS0LH9Ha1NfCREv2simyUtq1GZR6A7AFhuE1wF1wfC0DVYZNJUatw+Sn5J2urpOZzkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhB9k6tG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378B0606A332
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 14:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhB9k6tG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA981F000D9;
	Sat, 19 Dec 2026 14:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797689436;
	bh=5RoGoQAsez9q/cmkiDQfQZkluqov+c4ljmXwzLtTHho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bhB9k6tG3BZR89HA7ciQUJlh2gUKD+yS2Lk10qCo5URCcsfyvHjSJYwmXt24WC6R6
	 0DcX2rjXfs9yWBS9WiDwyDn7d6ipzwa37sGkoQv6JmL1SiNaeKzuZ5sH33vsEtK30e
	 O4cLblkAYr0Ip73iSXgUk7DRqJw/iRyEwgrOYHu9RBwm8STgE4NRfEsK7QQAhtWoPi
	 ijugGqeEXCCIJ3i2ts/JY3VS2PM8uGOgXB2hpn28OLrVnmBONLlkR2yZsK8U9g/0RA
	 3256c23Uk/7rip2vQbC22QNAi+asGallqJgoLT4uD2Vgwss9q59J4oTeZwP1ifH1LZ
	 ID8JCEuPJmSNQ==
Message-ID: <sashiko-outbox-279519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <tencent_80388CABD4C247FFD7279A5B7FC9909CC206@qq.com>
References: <tencent_80388CABD4C247FFD7279A5B7FC9909CC206@qq.com>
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
Date: Sat, 19 Dec 2026 14:10:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/9p/usbg: self-deadlock calling usb9pfs_queue_rx() under
  usb9pfs->lock
- [High] net/9p/usbg: holding spinlock across usb9pfs_queue_rx() causes
  self-deadlock
--

commit 072c55c23e0367274ee613ec70af4f9118f8f969
Author: Syh-Xiong <1850029304@qq.com>

net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()

This commit keeps the client and in_req snapshot and abort handling in
usb9pfs_clear_tx() under usb9pfs->lock, protects in_req/out_req updates
with that lock, disables endpoints before aborting TX, and rechecks the
client and out_req under usb9pfs->lock before queueing TX and RX requests.

> diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
> index 45b0ea594211c..d22466c773e07 100644
> --- a/net/9p/trans_usbg.c
> +++ b/net/9p/trans_usbg.c

[ ... ]

> @@ -523,7 +542,15 @@ static int p9_usbg_request(struct p9_client *client,=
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

[Severity: High]
Can holding usb9pfs->lock across usb9pfs_queue_rx() cause a recursive
spinlock self-deadlock on the calling CPU?

p9_usbg_request() waits for TX completion before queueing out_req, so the
host's 9p reply can already be sitting in the OUT hardware FIFO when
usb_ep_queue() runs.  PIO UDC drivers such as omap_udc, at91_udc, and
net2280 drain already-received OUT packets inside ep->ops->queue() and
invoke req->complete() synchronously:

p9_usbg_request()
  spin_lock_irqsave(&usb9pfs->lock, flags)
  usb9pfs_queue_rx()
    usb_ep_queue()
      omap_ep_queue() -> read_fifo() -> done()
        usb_gadget_giveback_request()
          usb9pfs_rx_complete()
            spin_lock_irqsave(&usb9pfs->lock, flags)  <-- spins forever

Since usb9pfs_rx_complete() immediately acquires usb9pfs->lock, this locks
up the CPU with local IRQs disabled during normal 9p I/O.  Previously
p9_usbg_request() called usb9pfs_queue_rx() without holding usb9pfs->lock,
making this a regression.

[Severity: High]
Should usb9pfs->lock be held with IRQs disabled across usb_ep_queue() on
every 9p RPC?

Besides triggering the synchronous giveback self-deadlock on PIO OUT
endpoints (including drivers like net2280 and udc-xilinx where OUT
read_fifo() completes synchronously even though IN write_fifo() does not),
this holds the spinlock with local IRQs disabled across UDC queueing and
FIFO reads on the 9p hot path.  Other gadget function drivers such as
u_serial.c and f_printer.c drop their spinlock around usb_ep_queue().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_80388CABD4C=
247FFD7279A5B7FC9909CC206@qq.com?part=3D1
