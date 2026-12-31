Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728952;
	b=eURjtKLqA6ZtbLopjQ6MAMb84Eqv2QwaLqEWfym2t8kuNkIIp8+Anv+AkiK/u/DXzTQW
	 RV/edJ5TNF0aLkmacunO582+08NtgiCKmxV41/fbjvIjApIPfcgLmBpyj1PBhwLwTVvkp
	 0bNj4nGKWKvegO+DNv4nnBvB4Ajo9lEH7SP0NZCTGFDn3DmapTIQ690myOXzRZSk5W/uk
	 vjsfaFOdJfEy4gfRAB8+hGVWmhWsWVlhpsqnOqVVxdZrVNq5zqchI80Z7iy1STzj5vwoe
	 JLcY5hNpuIrpLqMss69rkhccS/k3gl0LRoDMaD9Y6TpJMmBacJnA4gMwUaa3OsVrDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lNVhZaEXmNyIwrc2PCKaofzYfc3+T2bR9OjDYNDQfR8=;
	b=2CUBVqaUIrsP7lboIT06IDIY6WN4IBGwXYNXLqXHvn/cEjxQdOekC4Ec/k/MttGnRxoq
	 /KQn8xXr8AlWg4co6ZlXvk/s+4zpQ82LrSgmGwkASbLSmHwIYo3NH58OF5TDBz1Ep/Eii
	 /72iMuQNg9BhVupz/bAA+/elRjK7d6cZeEpztjq/77mwAPdqGbnB9/c99cjuD6tqf3+O5
	 Mi9PS3Ig7GLX5VTcjuTUM4UZymaHRIjTIY8gbvLbDEnO+ixn+w65WY9fwI6dkql7U98EK
	 rh+Exa5eS6jjxs/XpAhvOu88l9CSOdR29p4lb7Cn13eJa3u7RoefjHIVDwZDZNeC8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5qak7es;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7E4606A31F
	for <v9fs@lists.linux.dev>; Thu, 31 Dec 2026 14:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5qak7es
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA281F000DA;
	Thu, 31 Dec 2026 14:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728952;
	bh=lNVhZaEXmNyIwrc2PCKaofzYfc3+T2bR9OjDYNDQfR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5qak7es3f6id+tGA8izDg/KkZV/kuBQ5vwdyOznP3bzFwhPl3Z0ErjD6CHDEr+mC
	 LfzHURx5wUoyncOJCGpsYSt9vtSWMPUmzUZ+v69S98Q8w/x4CHgga5gUWWcs03SZL+
	 seGC/xxWw2nwESuw1vxPC/arKEvoG/gpS27HJk4uLt/Bnp+Slk+7rN9M5lF2T/C84z
	 Xqy8ggQTHBRy/fT/N+XFAAgLlDzq/QILu6yNa73B2jDNYyLXVXCs5/o6CymNVwJuYG
	 SdiH2+cKeaRt5Fp4F88vez/8NXhh1bc3AkZ6EPkSjfOFv+HvcmlBVSWwDL80U2VZVt
	 mCDgBpu6XSAoQ==
Message-ID: <sashiko-outbox-294027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/9p: batch bvec pages in zero-copy reads and writes
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261231143942.1734706-1-chenxiaosong@chenxiaosong.com>
References: <20261231143942.1734706-1-chenxiaosong@chenxiaosong.com>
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
Date: Thu, 31 Dec 2026 14:55:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/9p: missing Signed-off-by trailer in commit message
- [Medium] net/9p: hardcoded VIRTQUEUE_NUM - 2 maxpages causes -ENOSPC
  hang on small vq
--

commit 2d108cff04f84995de453c9f4e85d1b0f71a8e3c
Author: ChenXiaoSong <chenxiaosong@kylinos.cn>

> net/9p: batch bvec pages in zero-copy reads and writes
>
> Netfs builds one bvec per user page for unbuffered I/O.
> iov_iter_get_pages_alloc2() stops at the first bvec, forcing one
> synchronous RPC per page.
>
> Use iov_iter_extract_pages() to batch multiple pages in one RPC.
> Netfs keeps the pages pinned, so no extra page references are needed.
>
> Memory Savings:
>
>   Request                         Before (B)  After (B)  Reduction
>   Headers per 128 KiB read/write  262,144     8,192      96.88%
>
>   Each RPC allocates two 4 KiB header buffers.  The 9p request
>   trace showed 32 RPCs before and one after in each direction.
>
> Key Test Steps:
>
>   # QEMU local export tagged 9p, guest CPU 1, aligned buffers
>   opts=3Dtrans=3Dvirtio,version=3D9p2000.L,cache=3Dnone,msize=3D131096
>   mount -t 9p 9p /mnt -o "$opts"
>   mkdir -p /mnt/io-bench
>   # Prepopulate 64 MiB. Write, then read, then compare the data.
>   # Use 16 MiB for 4 KiB blocks and 64 MiB for larger blocks.
>   C program: int fd =3D open("/mnt/io-bench/data", O_CREAT | O_RDWR, 0600=
);
>              pwrite(fd, src + off, bs, off);
>              pread(fd, dst + off, bs, off);
>              close(fd);
>   umount /mnt
>
> Test Results (QEMU, 4 vCPUs):
>
>   Operation  Block    Before (MiB/s)  After (MiB/s)  Gain
>   Write      4 KiB    74.78           78.26          4.65%
>   Read       4 KiB    77.65           79.33          2.16%
>   Write      128 KiB  81.10           1,499.69       1749.17%
>   Read       128 KiB  81.87           1,584.09       1834.84%
>   Write      1 MiB    83.72           1,525.13       1721.80%
>   Read       1 MiB    82.10           1,606.67       1856.87%

[Severity: High]
This commit message is missing a Signed-off-by trailer, which is required
for all kernel patches.

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf673..816afa9ed3242 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c
> @@ -318,6 +318,17 @@ static int p9_get_mapped_pages(struct virtio_chan *c=
han,
>  	if (!iov_iter_count(data))
>  		return 0;
> =20
> +	/*
> +	 * Netfs builds a bvec per user page and keeps the pages pinned
> +	 * until I/O completes.  Extract a whole run of pages for the RPC
> +	 * instead of stopping at the first bvec.
> +	 */
> +	if (iov_iter_is_bvec(data)) {
> +		*need_drop =3D 0;
> +		return iov_iter_extract_pages(data, pages, count,
> +					      VIRTQUEUE_NUM - 2, 0, offs);
> +	}

[Severity: Medium]
Can hardcoding VIRTQUEUE_NUM - 2 here hang p9_virtio_zc_request() on a
virtqueue with fewer than 128 descriptors?

p9_virtio_probe() accepts any virtqueue ring size without comparing it to
VIRTQUEUE_NUM.  When a device has a smaller ring without indirect
descriptors, packing up to 128 scatterlist entries makes
virtqueue_add_sgs() warn and return -ENOSPC even on an empty ring.

p9_virtio_zc_request() treats every -ENOSPC as transient ring congestion,
clears chan->ring_bufs_avail, and sleeps in io_wait_event_killable() on
chan->vc_wq.  With no requests in flight, req_done() never runs to wake
it, so the I/O hangs until killed.

Capping maxpages using virtqueue_get_vring_size(chan->vq) would avoid
exceeding the ring capacity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231143942.1734=
706-1-chenxiaosong@chenxiaosong.com?part=3D1
