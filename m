Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268503;
	b=JERhvtadwugAM2LOmXSeFkkh5UAAm8aQzwdsX5cvNXry1Fi3Xvtfp2S8AVhflF9MNBuc
	 yCOc1Npu32N7Xd4XcMZ84sf0aNvHwjrcohlpSunxuJ/y0hzPEWfxJ8kuaR4wp0iRIbZJw
	 tu6/yB8uFITh5/1zFLOwKuL7rl0jAoNJ0ZVmS3jZc3tcPeJW93IOC6AOEU9PiZly2YAFd
	 B4ARAHadz3gDCmFEg1+D7TGqWmH/G7buzbsRK/F9bHcJLW5HeLfIxtwDsHbmjVpPQzJD+
	 XiNCaAw2BgCPMvc7YwDGWVmo15K7Vzpqm3c1zZKbgc1IAij3Sq3uHzEdMKBC9PiCOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
	b=m6QxXKVBaBCFrcSwaJ2FDgUz3qQLQl+ApgzgJnizmmde3kkAPqsHCrVQRqxJCFTTzxpB
	 09hBsxvMYM2f+1jxZsRI1VnQZoMgHdQLjT3vNpQGc/ZYQdtj177A8AI8Aeuyw7DXQKN2p
	 0fWdx6mCliAfA0qBB8m55B2ShDqiIeUG4jvfN4GfFfH6aq17uy/XOjj3SlxfhZJUbscI2
	 ZAtghCDgpBTFtaKSB+B+bZPRf9vOZg3sPnlowbnC8+A/xDF7wfi/DqOarLxuyqosEqgEM
	 Hn13LxCEv2JvxQ497ItCl4AmnPLw2Z32rnphn9BivyPg5m6LWWfCPLK7hq6ZbyFZINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=WUlI0WC0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28913606A334
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28913606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=WUlI0WC0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so36920045e9.2
        for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 09:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268501; x=1797873301; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=WUlI0WC071O4H6Zo99mUcpba6rE2qE++N19gzF1KriR3Vnzr3N2tUVdFnoY2Vpq7eI
         IkpcrX6vzRJ+6eCrF27UVl5L6HPkpMyGovOryLBJKGVDUTdZZyh2QxEFoy80wCo8URGR
         rPuU7ydNoPIviDWBt7aPIrBecV+Qmfbvx7Tlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268501; x=1797873301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=rmwjM+ikFr4fBj7bCLLj+RXNkdyp6gWeQRygJ1rfoTcdwOo8l9YRU5ExmxxKRYr7Qz
         O7sgeByjmrc1UaMen+J0KZ7KEypUaXEvBUb0ZWz9XjgnZWnAvLKbdudyjViAFRetfgN8
         h0ez5U9lbOby2Hcn8ohZXTIqTZso7B3iEH/+67oJHbK+3TdKGzWXk1CDsOB1JaZI0T9P
         JfsEwWupeIJSMgb2ARI/ZIXs7DSZWceIwHvv+ZOrJlCfQf4uIP7Itve3RjVr0jX34LqZ
         0GUk2P4p3B1/iqQEpDVM1uHR2Omyl0N9dDRoBNf61EXrodT3rHDjPHf+km3+vW4ubSzo
         Rv2g==
X-Forwarded-Encrypted: i=1; AL+hErFzp0QNJR2S5wAi/7XkKO1J1dFftlN9LrMl9c6bBBoN2jweNSIlKjMYuy55vB5IfyorhiK7@lists.linux.dev
X-Gm-Message-State: APuU4Z+4+fiYPze+ykUBBOw0V1fVYKZeqVcKNooum+dpb9jtWHEcAETO
	Fk/4WT6gbZNJVPfSftJHdpfTpimlUwvd0cpP4+yDva3F1oUP3JVHrw9HaMIPj/r8UmY=
X-Gm-Gg: AZFdTZdr7aP1X0bwS0QBNJHjriLo/pfpQKNkWtzQi+IqN5Q7QEzuLiJhs1d5oqo57aE
	jESyUeIbw2uq50pmYmUlwKMGO+VmL/9xrSKZjsSOpDf6oHwC6XsbHV+3A49BTt5hrb1heoRiftq
	QStIXIpHh8VUUoXWw34jACvoopiXXT9dStVhwv+62jCHumc0yVXAK259/y5ZLsY4MFjKx8h2V4B
	FJV6Be2Wac9uLKlvJmvO9gIA2DR+ZHx3vIaYLcDk87Mri/nZgLheGLjayjpwKishACyTJjDQMRr
	r7wQR2JZO/Ia/NXzO+BVtXPd2842zfyfD9auvHYSzP0nsEGJyWaGRXfWWgWfWK5e7W8xQ26tehJ
	WpWw8H6NKhWaz9IjiYWJEzGA8o1cQ9f7RSZqEbwZ78xAg2HucNTeY/Tson6M/uc73SlKrN5Kdmk
	ctQbrNyGho4SUG8+Vs78+oqiwTfBy+VQrX8EQ0egspMihaPHNfFrJeHovL3N7ERLvAZ/8moDTeV
	qHynwwb42zoUPne0bYJ9WmYKuJzrOuO7luBmhwsx+GSteJREziuUwnKMC001FZfDSP6HCCEOIhs
	AxePxvig8BcCq7xtlKeAWbzWs8Rkta2bT3Ye8f1C2QyNE/ISdo292hlVYYz/y7MzEM1P8A6UgM5
	yGsnHBoTF06h4TggKIZaadbRRdZq+Thc+yXJraUw26RHpZ5o=
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr127122115e9.34.1797268501456;
        Mon, 14 Dec 2026 09:15:01 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:00 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 0/3] 9p: fix i_size corruption with cached mounts
Date: Mon, 14 Dec 2026 17:14:23 +0000
Message-ID: <20261214171426.1490134-1-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

These are the patches Dominique requested [1], for the cache=mmap data
corruption Pierre reported [2]: a stat racing with appends can leave
NUL bytes in the file on the server.

Patch 1 is Pierre's v2 patch.
Patch 2 is David's sketch rebased.
Patch 3 is my fix for a NULL deref that patch 2 introduces.

Patch 1 on its own fixes the corruption reproducer I posted in November
[3] and my hang reproducer [4] runs to completion on it in 31s where
unpatched v7.4-rc6 gets stuck.  The hang is a separate facet of the bug,
bisected to 9546ac78b232.

With patch 2 applied the corruption is still fixed, but the hang is
reintroduced. Patch 3 is required for the changes in patch 2 to be usable.

Tested on v7.4-rc6 and v7.3.8 in a VM against diod over TCP.

[1] https://lore.kernel.org/v9fs/axhzQFYqapjVVEUZ@codewreck.org/
[2] https://lore.kernel.org/v9fs/aea6cd1d-ff2b-4288-8196-edfdfd1539f6@app.fastmail.com/
[3] https://lore.kernel.org/v9fs/e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk/
[4] https://lore.kernel.org/v9fs/9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk/


David Howells (1):
  9p: fix data corruption with writeback caching during concurrent stat

Michael Mulqueen (1):
  9p: fix NULL deref in v9fs_vfs_getattr_dotl()

Pierre Barre (1):
  9p: fix i_size update race in getattr with writeback caching

 fs/9p/v9fs.h           |   5 +-
 fs/9p/v9fs_vfs.h       |   3 +-
 fs/9p/vfs_addr.c       |   1 +
 fs/9p/vfs_dentry.c     |   4 +-
 fs/9p/vfs_inode.c      |  87 +++++++++++++++++++++++----------
 fs/9p/vfs_inode_dotl.c | 106 ++++++++++++++++++++++++++++++-----------
 6 files changed, 146 insertions(+), 60 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

