Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991331;
	b=iJ7heBrdStYHhCArUfYzOYA7+geyPJ24nBPKWTNFuikqgaYHJQXFyyLiSvzy1aEZbeVH
	 CLhglNm8UrGUIQya/uPIW7BnCx0BN5ZKYW9Ukvsa/8ZXTb2Y+3Z443wt4Wqi0lv/Ch+CU
	 uHiOScUbCVNQWLfxpqPWTpgW3bbtRNK9KbH51lax6qy1Lz9QTkSYL+g4kM3cGni5t40zz
	 nyWCjlQXt0xtoeRPWryOq99UaAdXFTd8JWpDZht+dc/PY17bajQKa7HHMhfqe5C+DsUr9
	 nGTQKVnYhLajMNuKDan+swDxhYbbGbJ+yYNA79HGscDA8KOQ7cdN+PiPKjsrpexrspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991331;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=8rzbnrJqgF9EzrM/smVkbwTIH25koFqJnRVXCRFDd+k=;
	b=a8FeJ+mFrS2ZXxU/FJ7uOL22VP2AtnLSYRqJFQ7Dn8yb0eBunVxpa46pM8253mVc/vcM
	 /qqzm1hW8n6aS1GYktUtGoEEyPpwXZqeT4yaurgdI4SZTZdESMb7MyAMzNN/8jctfSD7S
	 HvGI365l0V9iidUYyxionefUICvsYvLK5dNQ0qsLDm6jlWRb4hOaAHht3VfFlD8Jv5Fyg
	 3oN0Dk3PQLtT5MeQ9l1YNHMsYUPv5g4p9Aeg9v8uiEHj8cqtSp/jNKm5ACFIcXSJhyUx+
	 UW9pOLzuv3xrDxttKQ8YD/IlbwsiikWiSt9/LkctWyZlkJ1wu0MtjH0xrGPqs6/Pwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrXkooB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C7F606A31A;
	Wed, 23 Dec 2026 02:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrXkooB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B478A1F000D9;
	Wed, 23 Dec 2026 02:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991331;
	bh=8rzbnrJqgF9EzrM/smVkbwTIH25koFqJnRVXCRFDd+k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KrXkooB97NqQQKBaD451SppMfDEt89tg2qr+Puz7fC6V8KSAMF6JIenAP+pcuimnD
	 YCEg+ndlazv5kypAwmB1RCOwzgtD6o9U0LNlJcbnpwJkO5BqpBlsg58UoteageoPEa
	 5qET82Xf6kViumLVCeDL4vpc6rNVzPhUSIUCDJoT40+1eRbsFDGRCwyULK0RLRCjVT
	 3DVc8UA9emFelmM6piUuXQQI5ROh9+i1sqfS+22kyfuwHmmM8mLyvsSFaAj6wJjZ0C
	 ZRaEmgcJDNSjm6fJoDo4/zuhdf49AWEDTTt0lcYUmwfLOGAOFaFHBkItVnPfID+5PM
	 jJlAkUvwAJOfw==
Date: Tue, 22 Dec 2026 18:02:08 -0800 (PST)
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
Subject: Re: [PATCH 2/2] 9p/xen: don't read the grant references back from
 the shared page
In-Reply-To: <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
Message-ID: <27a50347-e7fb-9beb-d523-b3097542b8ac@kernel.org>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com> <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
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
> xen_9pfs_front_alloc_dataring() publishes the grant reference of each
> data page to the backend in the shared intf page, and the frontend
> reads them back from there: xen_9pfs_front_free() and the error path of
> xen_9pfs_front_alloc_dataring() pass intf->ref[] to
> gnttab_end_foreign_access(). The intf page is granted to the backend
> with write access, so a malicious or buggy backend can replace the
> references.
> 
> The frontend then ends grants that it does not own, which can revoke
> access given elsewhere in the guest and put a reference on the grant
> table free list twice. gnttab_end_foreign_access() does not check the
> reference against the size of the grant table, so an out-of-range
> value can make it read and write out of bounds. The data page grants
> whose references were replaced are never ended, but free_pages_exact()
> still frees the pages, so the backend keeps access to them after they
> are returned to the page allocator.
> 
> Keep a private copy of the references in struct xen_9pfs_dataring and
> use it to end the grants and to reset the entries afterwards.
> xen_9pfs_front_init() caps the order at XEN_9PFS_RING_ORDER, so a
> fixed-size array is enough.
> 
> Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
> Cc: stable@kernel.org
> Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  net/9p/trans_xen.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
> index 9c02aab53584..91fc90355c6f 100644
> --- a/net/9p/trans_xen.c
> +++ b/net/9p/trans_xen.c
> @@ -48,6 +48,8 @@ struct xen_9pfs_dataring {
>  	struct xen_9pfs_data data;
>  	wait_queue_head_t wq;
>  	struct work_struct work;
> +	/* intf->ref[] is backend-writable */
> +	grant_ref_t refs[1 << XEN_9PFS_RING_ORDER];
>  };
>  
>  /* One per 9pfs share */
> @@ -304,9 +306,9 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  			for (j = 0; j < (1 << ring->ring_order); j++) {
>  				grant_ref_t ref;
>  
> -				ref = ring->intf->ref[j];
> +				ref = ring->refs[j];
>  				gnttab_end_foreign_access(ref, NULL);
> -				ring->intf->ref[j] = INVALID_GRANT_REF;
> +				ring->refs[j] = INVALID_GRANT_REF;
>  			}
>  			free_pages_exact(ring->data.in,
>  					 1UL << (ring->ring_order +
> @@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  		if (ret < 0)
>  			goto out;
>  		ring->intf->ref[i] = ret;
> +		ring->refs[i] = ret;
>  	}
>  	ring->intf->ring_order = order;
>  	ring->ring_order = order;
> @@ -400,7 +403,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  out:
>  	if (bytes) {
>  		for (i--; i >= 0; i--)
> -			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
> +			gnttab_end_foreign_access(ring->refs[i], NULL);
>  		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
>  		ring->data.in = NULL;
>  		ring->data.out = NULL;
> -- 
> 2.50.1 (Apple Git-155)
> 
