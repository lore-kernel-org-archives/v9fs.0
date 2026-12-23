Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991310;
	b=OxwIrYkqZO3Sth4q8gGhyXy6nNsWlJfrpKcJzZgKdjp0DBwwK0MWG9nd7qgxRe1r2WH/
	 o9dlpaPf9c9rTgkkDuzTwCiQpQ9CCAmdv9mr2c4S3piXzi3v8Y8KrKZBV1O3dK9HG+2nF
	 Ztg0lgv6McKs/BEhcZjLabpda56NgwFkn6ohkmeEQfxi9flHcBR+7QRN379kbb8H3FqZp
	 26LNYzn5UFXkBvzpXCb777PBteo4c+AiseiPI9d1knpsJpotWBdzP6vAE5Yj4N505f6i0
	 2yY/7vD7YU4GLGWraQs8zkeo9Dqdnalvs+Bkxii+FaoLQhmVt650aMdY71eNfE2bk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991310;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=yIDq4o9j93iDkCXBqbGXtVtK9N8vsQN2u/Ve+f+Y/5o=;
	b=qRE3NEHbAJku4urkJfVx+i2WiLHMk4xyCUZ3BRdN9YwYlQR7nwb/kHg49zdhrITPWdYi
	 gnvDRqtF3u17fQrtCgmqlUq+CXNNNo72xmQ8/M8lRGCQVn2cQQMETYO4MkDF7hWUNU2OL
	 ygpT71mtVTeRP2fpTg4tgBk6659Gxhv6bVnM0rkYNzT1qImb3OlBCWMHXiq65qjeQq0d5
	 UP0Rob4tyGnzEsBY8QfbziugWICpqHNeGfRQGaXpPpoeU7gDJNQw2AZgQy1MVDALqG3gC
	 3xvRDlzoTjtOX/Me8BM7pTbzzLr6IzJwWlIwsR91nVSHwpUjcEVps74S6OzNxw1D6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIMgRVF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4F1606A31A;
	Wed, 23 Dec 2026 02:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIMgRVF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26FB1F000D9;
	Wed, 23 Dec 2026 02:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991310;
	bh=yIDq4o9j93iDkCXBqbGXtVtK9N8vsQN2u/Ve+f+Y/5o=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AIMgRVF6Yb/pXa8G21xMAoevSSOz/W3nrIfDRs5wnlSY18YevX4loJzr8Oi3dbS8o
	 woCTudXY03tRMKMK4Bx0gf1AAU31vBqrwJkLeeAKnFwSOCCGcp9x16d6gbVs7+BPU2
	 2T0nu+8s4prlH86QUH4WBT6QijstmxibnENn8XaUg9vQkh54fgJyXvqWQfQw8NTHlw
	 A8x0h6AbcpxuvNkPhllNGqJX4EBAAG6tlGS2j42fCF02nzBkK0LCeLfmHH+UyNTqLY
	 RS0E+rR7D9ma5MphjZpQSWBAe74mvNu6PE/TL8/Ek50UzkxEpjpo68Jml0DuHqOuPe
	 S4nI8OUA17Xyw==
Date: Tue, 22 Dec 2026 18:01:48 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
cc: Eric Van Hensbergen <ericvh@kernel.org>, 
    Latchesar Ionkov <lucho@ionkov.net>, 
    Dominique Martinet <asmadeus@codewreck.org>, 
    Christian Schoenebeck <linux_oss@crudebyte.com>, 
    Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, v9fs@lists.linux.dev, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, 
    stable@kernel.org
Subject: Re: [PATCH 1/2] 9p/xen: don't read the ring order back from the
 shared page
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
Message-ID: <c834528e-af37-dfd7-b654-163bc180f4c0@kernel.org>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 22 Dec 2026, Mohammed Alquraini wrote:
> xen_9pfs_front_alloc_dataring() publishes the data ring order to the
> backend in the shared intf page, and the frontend reads it back from
> there: XEN_9PFS_RING_SIZE() uses it to size and mask the in and out
> rings, and xen_9pfs_front_free() uses it to bound the grant revocation
> loop and to size the free of the data pages. The intf page is granted
> to the backend with write access, so a malicious or buggy backend can
> change the order after the rings have been allocated.
> 
> With a larger order, p9_xen_request() can write and p9_xen_response()
> can read past the end of the data pages, at offsets the backend can
> choose through the ring indexes in the same page. At teardown,
> xen_9pfs_front_free() can read and write past the end of the intf page,
> and free_pages_exact() frees pages beyond the end of the allocation.
> 
> Keep a private copy of the order in struct xen_9pfs_dataring and use it
> instead.
> 
> Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
> Cc: stable@kernel.org
> Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  net/9p/trans_xen.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
> index 690d941236b6..9c02aab53584 100644
> --- a/net/9p/trans_xen.c
> +++ b/net/9p/trans_xen.c
> @@ -22,7 +22,7 @@
>  
>  #define XEN_9PFS_NUM_RINGS 2
>  #define XEN_9PFS_RING_ORDER 9
> -#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
> +#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->ring_order)
>  
>  struct xen_9pfs_header {
>  	uint32_t size;
> @@ -38,6 +38,8 @@ struct xen_9pfs_dataring {
>  
>  	struct xen_9pfs_data_intf *intf;
>  	grant_ref_t ref;
> +	/* intf->ring_order is backend-writable */
> +	unsigned int ring_order;
>  	int evtchn;
>  	int irq;
>  	/* protect a ring from concurrent accesses */
> @@ -299,7 +301,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  		cancel_work_sync(&ring->work);
>  
>  		if (ring->data.in) {
> -			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
> +			for (j = 0; j < (1 << ring->ring_order); j++) {
>  				grant_ref_t ref;
>  
>  				ref = ring->intf->ref[j];
> @@ -307,7 +309,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  				ring->intf->ref[j] = INVALID_GRANT_REF;
>  			}
>  			free_pages_exact(ring->data.in,
> -					 1UL << (ring->intf->ring_order +
> +					 1UL << (ring->ring_order +
>  						 XEN_PAGE_SHIFT));
>  			ring->data.in = NULL;
>  			ring->data.out = NULL;
> @@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  		ring->intf->ref[i] = ret;
>  	}
>  	ring->intf->ring_order = order;
> +	ring->ring_order = order;
>  	ring->data.in = bytes;
>  	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
>  
> -- 
> 2.50.1 (Apple Git-155)
> 
