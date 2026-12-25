Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214316;
	b=ZVjZNiaRdjes0GkLlDLggeITuf4jU1vVQhV81tTYtAXVEwO7nEWPJxhmiwOHfBpM0GEl
	 iDlAfqYlGZOIZBGnDNZQ4SyiS23yww8ttj2HrFf8x4gApcIkRwLBfIW0Zqiuf/gg1Kyun
	 x4eU2d/wozo8CjcUOFBCz9QyzEh+un4Iqw8hy3XDGlKxybWbys5WZCHyNL6VsePVtoBDb
	 /19V+lfr6iNkVZLf3iV64Xj/6BRtKl+RazDaW5tdmqunIZhA+JbOdGP9UwA5wIk4T2wHG
	 v+idYpg7mjgFNVBW1JmR2AQAAogv5qEg8EiX8DVdrMS+anM+Ip1i2CfjVX8cs7HgCUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6lRU2TDu7LNyciEWh3FmQNxNuxcE3eRzu/9FfyylI08=;
	b=FjwDzn/8L54qqhdzdleJ3IAn/mHNPxl0XMno/nT1Ut8rec6Qoz2mB/GOoR8em3r0M1wE
	 5nHPpC5urU0gnlxgSqb2VX94tUiLScVN/TnShfZ/tkjr0771RNsfYbA+z03LkYQYqAg7A
	 InDsjzUMvSVymqiz0DpXHrfFAHf4I2/Jzv9t3rMnuridCJkXvCrgRzFPuiM45sSxcwM+m
	 Y8wGPzCG9ScGiyDwpW+mGgR49ykFssaar7GH+1Sn9un+ZBGI0W+NtJ35Nmilvcw1CunkO
	 Q/MbPoPz/Uc4xtix6zYf2JhVkYkUvCQrEN3g/Yo/+91Ky2IsSAds2KbP0OqUKaknyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=PANKERXs;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A12F606A31F
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 15:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A12F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=PANKERXs
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 9778D14C2D6;
	Fri, 25 Dec 2026 16:58:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1798214301;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6lRU2TDu7LNyciEWh3FmQNxNuxcE3eRzu/9FfyylI08=;
	b=PANKERXs9ukwCRG4qhSk7uDMlhX6GmxHs3aPxoYTiF5GG/dInDI3KvxKTraXFXBCqHWXEy
	zrmoInQLgD/0GUJo2U/RoshM3M22LXqLApePsMvkxFs2Wc3L0jwFVB3uzNKwRiUakEwcR2
	gK8f/dKiGlgDIPa7W6BVm/VOLZkk6LNjnraL6ybGc4d+IS8M7Dhb0Hs3lggR7fXXIhOlJD
	Nn4UohwbOO5MqX0sZktaAQqaqClS1TTXN1Rq2M67gZOr+zz6OLVXi9HJn1mUNTiIgXsfCN
	sg5PNpnWaKdRbHSixhdudeOOZsxNPc6YgJEof23mzc2d0wlDZiDeC+PwqSA+mA==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 6b741f85;
	Fri, 25 Dec 2026 15:58:17 +0000 (UTC)
Date: Sat, 26 Dec 2026 00:58:02 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Christian Schoenebeck <linux_oss@crudebyte.com>,
	Tingmao Wang <m@maowtm.org>, v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/9p: Also drop APPEND for O_RDWR opens when writeback
 cache is used
Message-ID: <ay6SigX6XootTlks@codewreck.org>
References: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <OS3PR01MB102513C24A5377E3D71036DC0E725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <OS3PR01MB102513C24A5377E3D71036DC0E725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>

Jiaming Fan wrote on Fri, Dec 25, 2026 at 09:07:03AM +0000:
> > Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode when
> > writeback cache is used") only handles O_WRONLY. If a file is opened with
> > O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed to
> > the server.
> >
> > This corrupts files with QEMU as the server. QEMU opens the file with
> > O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
> > writeback of a cached page goes to the end of the file instead of where
> > the page belongs. With cache=mmap, on a new file:
> >
> >   write "one\n", fsync, write "two\n", fsync
> >
> >   expected: one\ntwo\n
> >   got:      one\none\ntwo\n
> >
> > Drop APPEND for O_RDWR too. If the server refuses that open,
> > v9fs_file_open() retries with the original flags, same as for O_WRONLY.
> >
> > Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to Documentation")
> 
> Thanks sashiko bot, this fixes are wrong
> 
> So, Dominique, what do you think?
> 
> Is this worth fixing, and does dropping APPEND for O_RDWR too look ok to you?
> 
> If this approach is ok, I will post polished v2

I don't really care about the fixes tag (didn't check but both commits
got in around the same time so it'll get picked up with same versions),
but the [high] priority comment is correct (I think, from <2 mins
looking at it), and the current fix for O_WRONLY was bad wrt direct/sync
IO, so please send two commits for v2:
- one to only disable O_APPEND if P9L_DIRECT/NOWRITECACHE isn't set (see 
v9fs_fid_add_modes()) and
- one for O_RDWR (which is indeed something that needs to be fixed, so
thank you for the patch!)

Thanks,
-- 
Dominique Martinet | Asmadeus
