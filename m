Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281352;
	b=KCrbqz83dNdUM/0qR+yPaRzDcYEPdgm78v3Z0hnde1jfDakR++wk23U6iBSBqLpuVYs0
	 irlInLwDDZDwAVrYPGrFPm3xMTF673B7JcPNNWuzvmA9mQA+U7GkBvhJ9GSGu8ItElFae
	 qpRfRmUcFeKpuQ00xuG5rjzYiaQO8SOp/9CE6p46u/uleVRfjvtG5E0oL2367j2qFer4a
	 XCNpKl6tD5ziS5JsqkF2BQsMU4Tzt39HNWzaMP2yA5f1UpvcxJvbZL3E2VriV+0I4AEvm
	 fDTs6Qpnr7klQ8g3jMe+seE230Kcnh/ODzDCIDUm9VCMgYGAS/Q4UeSBqEMyj8q+s3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=E16qQaKIXrPvauHcnCvmzni2P9t76fNoYjWsBIQg/oA=;
	b=ncAIfy3UCGQCNH7IOgRyFGNGp5WLfj/hmUCCbd+gwvRKC9DrtBlLv/rprvBjXq+Tmpxu
	 n6A9YVSjDeRobxhr9KVdQqXQLIY9uGQl8x/qoZjt26EllL5S50QFCSsk6nJ0tO7Vmi+fJ
	 TETc+XD9v8H1qYnWz8INpmcwtcfdkXZItBJ3r+XwugiapIUbpEHQ86tPKF/8+S66jRODO
	 Bnpv49mkMEeMfbTElyxEChdVF6FeujrEyy5bOYn3dc6HrYsvDlZ+jgmq65oxnQ5092R7O
	 Xc3KMd5WgWzxhMybv9KWFMLSihm0Dq8bmtJpVGj5xh+wfWKrSbCdWHMkMEXOJO9oFiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=PuWzBUxy;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884D9606A33C;
	Mon, 14 Dec 2026 20:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884D9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=PuWzBUxy
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id CF96614C2D6;
	Mon, 14 Dec 2026 21:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797281346;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E16qQaKIXrPvauHcnCvmzni2P9t76fNoYjWsBIQg/oA=;
	b=PuWzBUxyC5uhdXnXJ6KahsBRTiybmAf4VPQBj/4zOVEs5iAkJcQ5m/cPJnzBbDde/7n0uA
	7MPV1PsxQpSkUTWMtHI+s/scS1zs6+IJKyQXcgN1d0d4FVbOWNGwjuUjHb3UdYcvh0b8qT
	UdrBimAFhapK4dmc8gDLudRG559zV+3fOX1jRV0gw3HEKIRlZGRBYojm4pt41HJqcuqCMC
	egCWG/p/SbzwY86yyiKDJMQUqHxBjxkEf/Dc5LsetGbOfWOrdAECyC3t4mUe8TNQ9mI8hE
	/bbt2Xh+hJJJvbTyY2NZGBQmE/qQKIJz69gVU5WpwZk6Idt9afBMke/wzClbWg==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 54184085;
	Mon, 14 Dec 2026 20:49:02 +0000 (UTC)
Date: Tue, 15 Dec 2026 05:48:47 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Michael Mulqueen <mike@method-b.uk>
Cc: David Howells <dhowells@redhat.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Pierre Barre <pierre@barre.sh>, ericvh@kernel.org, lucho@ionkov.net,
	linux_oss@crudebyte.com, v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Linux kernel regressions list <regressions@lists.linux.dev>
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
Message-ID: <ayBWL9F3zFlR0F4s@codewreck.org>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
 <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
 <axhzQFYqapjVVEUZ@codewreck.org>
 <9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk>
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
In-Reply-To: <9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk>

Michael Mulqueen wrote on Mon, Dec 14, 2026 at 03:51:42PM +0000:
> Thanks. The hang reproducer is below.

Thanks!

> The requested patches will follow shortly.

And thanks for this as well, Sashiko had a lot to say as I expected it
would for such a patch, I'll have a look and ping David on IRC for both
issues.

Regarding your follow-up patch fixing the null deref I think it's fine
to keep separate to keep authorship straight (as long as I mangle in a
Fixes tag before sending to Linus), I'll try to keep it that way unless
it's too much effort at some point (e.g. due to previous patch being
reworked heavily by someone else)

Either way it's really helpful, thank you.
-- 
Dominique Martinet | Asmadeus
