Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179522;
	b=iU6pjMiG5oyFTk5jecdcYhX1Mue0h7g5tCry+KqEwPk6vN2fnti9Ckwc33i5U42rMvdv
	 AGFHz8QLNHNsCNRNOEhiWlF71I2CZ8aNgqRNECL6Pl2GMwl58zpPgl907bxummJOpLYFW
	 9oJR5av+xTfuz/Euf64TYHigzEJKE3FWbkSuqfeee9B5iZMyGxqVnLrbCh2Dcg974Hxad
	 tRb+XUFMN23kXrdbcx1gyjOa1yuXHRB7YtNIwoIbjAXV95sCOP8FO8mnaQs7qXQQgGnHW
	 Gzm1l4SNBT4U4Fk2+s2ccTSDwrlC05sx4m5FRKKmiR3rX5sl0NI3DDAnMcsQbNjrvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SkAsUzkTVShJGXHOkNxtM6+vDDGJ60ZzJDF+I5uh28o=;
	b=tZ/oGJujmOqqG/Dildj1ncDMJ4e/fSR8PHxILVSs8mT3w3iy6O7pWw9MgpwekdJs0c1K
	 x409TYK3bXkWZ3/tu6LqDnPR9YEmdTilKp6irFkKBf63sep/jsCux36xzL2fQyxJsOrpU
	 m1tEtK6xJiHZTyb0ev9bgtgJg+hLTAuycCKlDtQ9QekNHCy8LLwMmOjMdZsDV1lNE58qF
	 RgzTk/ls55wpojAbWW5rmtC9KkCaxsRqsQV//wGDzFM0CfoPU2AquLNjOSv+WFt9Gmjgv
	 UWrDIHm0EQo0U61ZmBMWqU0kREcZZ52NkDgY0zfYM3TrbObk5Z64ET9lBDTwhBuBNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8ZFMynV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060B6606A321
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 06:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8ZFMynV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8204A1F000D9;
	Fri, 25 Dec 2026 06:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798179521;
	bh=SkAsUzkTVShJGXHOkNxtM6+vDDGJ60ZzJDF+I5uh28o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y8ZFMynVwO0WMjXfEXqauH/p3ZWdtmx7N2D0mD7FCgDxNN5NOthYaq73jLxgcxINk
	 hf3Dj70on6X5gl9rLa+AiFZhkzb58yF73iM8LIdj5rdZTxvYdSsBSnLXbz+I8ZsiVP
	 UZ8d9V1d79bs0/oU/bT8ajcwhXJFiJM+uea8vrJItVE3CZze+fVFlyHIu0mI9m/ULm
	 LcXQHzR+IU4nB99XyzsijpYOoCgxG74nmhbHdQCDJqFxNX/byOdwug6ImbGlyYnbo3
	 2gSqm8z3WyXrXW8Vni+SENGXW8ZX2rA2SruD/MwI57GYTdfLRx3PvwcHVGtHkISj18
	 9s75sEQ6UGZwQ==
Message-ID: <sashiko-outbox-287945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fs/9p: Also drop APPEND for O_RDWR opens when writeback
 cache is used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
Date: Fri, 25 Dec 2026 06:18:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] fs/9p: stripping O_APPEND for O_RDWR breaks unbuffered append
  semantics
- [Medium] fs/9p: v9fs_file_open() retries failed O_RDWR opens and sets
  P9L_DIRECT
- [Low] fs/9p: Fixes trailer cites wrong commit 4eb3117888a9 instead of
  1543b4c5071c
--

commit c9c2aa44f3306f6ee608fcce246829dc86b4024f
Author: Jiaming Fan <fan.jiaming@hotmail.com>

> fs/9p: Also drop APPEND for O_RDWR opens when writeback cache is used
>
> Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode when
> writeback cache is used") only handles O_WRONLY. If a file is opened with
> O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed to
> the server.
>
> This corrupts files with QEMU as the server. QEMU opens the file with
> O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
> writeback of a cached page goes to the end of the file instead of where
> the page belongs. With cache=3Dmmap, on a new file:
>
>   write "one\n", fsync, write "two\n", fsync
>
>   expected: one\ntwo\n
>   got:      one\none\ntwo\n
>
> Drop APPEND for O_RDWR too. If the server refuses that open,
> v9fs_file_open() retries with the original flags, same as for O_WRONLY.
>
> Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to Do=
cumentation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>

[Severity: Low]
Does 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to
Documentation") actually introduce this bug?  That commit only converted
v9ses->cache from an ordered enum to a bitmask.

The bug was introduced earlier by 1543b4c5071c ("fs/9p: remove writeback
fid and fix per-file modes"), which removed the dedicated O_RDWR writeback
fid and rewrote open flags only for P9_OWRITE.  Should the Fixes tag cite
that commit instead?

> diff --git a/fs/9p/vfs_file.c b/fs/9p/vfs_file.c
> index a983ef8667137..bf660ee574e8a 100644
> --- a/fs/9p/vfs_file.c
> +++ b/fs/9p/vfs_file.c
> @@ -61,10 +61,11 @@ int v9fs_file_open(struct inode *inode, struct file *=
file)
>  		if (IS_ERR(fid))
>  			return PTR_ERR(fid);
> =20
> -		if ((v9ses->cache & CACHE_WRITEBACK) && (omode & P9_OWRITE)) {
> +		if ((v9ses->cache & CACHE_WRITEBACK) &&
> +		    (omode & (P9_OWRITE | P9_ORDWR))) {
>  			int writeback_omode =3D (omode & ~(P9_OWRITE | o_append)) | P9_ORDWR;

[Severity: High]
Can stripping o_append here (and in v9fs_vfs_atomic_open() and
v9fs_vfs_atomic_open_dotl()) break append semantics on unbuffered
O_RDWR | O_APPEND fids?

When a file is opened with O_RDWR | O_APPEND | O_DIRECT (or O_DSYNC) under
CACHE_WRITEBACK, v9fs_fid_add_modes() still marks the fid P9L_DIRECT or
P9L_NOWRITECACHE.  v9fs_file_write_iter() then bypasses the page cache and
calls netfs_unbuffered_write_iter().

netfs_unbuffered_write_iter() only takes a shared inode->i_rwsem via
netfs_start_io_direct() and sets the write offset from the local cached
i_size in generic_write_checks().  Without server-side append, concurrent
writers race at the same offset and silently overwrite each other's data.

> =20
> -			p9_debug(P9_DEBUG_CACHE, "write-only file with writeback enabled, try=
 opening O_RDWR\n");
> +			p9_debug(P9_DEBUG_CACHE, "writeback enabled, try opening O_RDWR witho=
ut append\n");
> =20
>  			err =3D p9_client_open(fid, writeback_omode);
>  			if (err < 0) {

[Severity: Medium]
Does broadening this check to P9_OWRITE | P9_ORDWR cause a redundant
p9_client_open() retry on plain O_RDWR opens without O_APPEND?

When O_APPEND is not set, writeback_omode equals omode.  If the first
p9_client_open() fails (for example with -EACCES), the error path issues a
second identical open request, doubling open-failure traffic.

If a transient error clears before that retry succeeds, the fallback also
sets fid->mode |=3D P9L_DIRECT and silently disables caching on a file that
opened with the original O_RDWR mode.  Only taking this path when
writeback_omode !=3D omode would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OS3PR01MB1025110F92=
68C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com?part=3D1
