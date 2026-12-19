Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690680;
	b=uLyOA/AvT2+9E1dzEQkKtWoFMypaOmShfSUr+/eZzfvEB1BN8ExSly/8rAbl3SYV7nca
	 f7fiuH7NTiUmVanHkEeI51YKxcx17ndqvvLeQ7b7GWAc8/SnN3Oyysmx4nrKSK955IhKR
	 wi+uNH98bEBH45qfSM+xsLUgUYn6HnSeGpPXKejHPoVlUkhoLiVGzhUG0uhvdzTqqsdz5
	 LTcacX1TJeQxPyAS18qfFy/UQ+QyslIRSXBajqEUKvjtIXH/m2EUajea15GDiU2T6v1+m
	 oUmnIMO+IUcwDWvydeVdmWGsJxLoyR3gzBfRHnX+QtC74K54YMKRPARTnVEpFBfiZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dy6UqDTg3rhee+OvBsFSotwjlmTZNXCD8JBg3dkZ+zU=;
	b=JUxzbZ2tyA3XrWVd3eRZ8hdFOT3MI81bYWOPuALniVWOq+RxXA7bXWl7mnEtNyvcxLsx
	 LnlYiKMoiuexZPbYNR7qrbH+Tf3qf1KdBRidmEIjCsF0Ohx/ozzlw3xX7eyztYl88wXw2
	 tUa3ief1/TYInxdB054oaY1WHYuR8m5T8VKXlqLo4ldDCWIaMvQRkjUf2ZW1bEtokSSep
	 BJ5O+5JLq+aOVzegq4aXM9nDfbmLpwXCE9YS+MW9KX0QlaFy3SyiuXyAz5IOaM1FzCStt
	 9sxxzRIM5h58ru8I5CNkid+faWC373d2QelYSFbbd+71H+0x0xKM8vl8xbbRjmtkQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgpBqiaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AC8606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 14:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgpBqiaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222F41F000D9;
	Sat, 19 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690680;
	bh=Dy6UqDTg3rhee+OvBsFSotwjlmTZNXCD8JBg3dkZ+zU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HgpBqiaEgWTJ+45lisxYvqJQ8GA0W9LmxyCaUnZ2kArQRX9f9CvoxCQ7aQR3b2QNF
	 Y7mRn1ke4vQei3gtr/6jGY3mhlBYsBJsA34HpzBRCgtLp+hICQAsxl9ttIIXGByyPK
	 pAyEcVgcXwcI1Wn9xKRtmm+1KEaoY9WItLaC2kVciRhs91+wqUjKrOoJGXNh3wcXGG
	 vn+MzPS/lTlPgt8yZdkrWJsl81NDKEjYyFLkdMjL33PaQ33g3nCJeqezqDjoTDumy6
	 +gd2olKxyfDLZPgs6tzw09l3vLBOHuJGTgtlpLwsFv1cUjiflz3rT+A9o7C7Zqx8tG
	 yB0r3ZR1EAlcQ==
Message-ID: <sashiko-outbox-279523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] 9p: instantiate dentry in v9fs_vfs_link()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiang-Shiu Liou" <shiangshiuliou@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261219141954.58659-1-shiangshiuliou@gmail.com>
References: <20261219132349.56084-1-shiangshiuliou@gmail.com>
 <20261219141954.58659-1-shiangshiuliou@gmail.com>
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
Date: Sat, 19 Dec 2026 14:31:19 +0000

> v9fs_vfs_link() creates the hard link on the server but never
> instantiates the new dentry, so a successful link returns a
> dentry with a NULL inode.  Callers that inspect the dentry
> immediately, such as overlayfs when it hard-links its shared
> whiteout template in ovl_whiteout(), then hit:
>=20
>   WARNING: fs/overlayfs/dir.c:218 at ovl_create_real
>=20
> and the whiteout creation fails with -EIO.
>=20
> Instantiate the dentry with the old inode on success, matching
> v9fs_vfs_link_dotl().  Also walk from the parent and attach the
> unopened fid to the new dentry in v9fs_create(): without its
> own fid, v9fs_fid_find() can fall back to an open fid belonging
> to another link of the same inode, so rename, remove or open
> on the new link could act on the wrong path.
>=20
> Fixes: b6054793069b ("fs/9p: We should not allocate a new inode when crea=
ting hardlines.")
> Reported-by: syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D5fd970d204dd5e944326
> Signed-off-by: Shiang-Shiu Liou <shiangshiuliou@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219141954.5865=
9-1-shiangshiuliou@gmail.com?part=3D1
