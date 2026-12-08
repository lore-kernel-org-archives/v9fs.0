Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764511;
	b=l7vTDSoyp6enFF5561BMHTWv1GedQGmemAjvLIzs0mZw/Iwki3iuUiIbkWlkj8oTRmCk
	 KtKukNdkvFn4O1OwL6AKrl05XWb0JhPGB0GVOVpDLfUNMdLFML5XNMFzmYEzQv4rcYhEj
	 oEAIk9J1DkiNSec1V74HgRudaGNEiqRWgGH+jepWxVx+FJqdfxEL/+O/2p7+B5GTi/x0G
	 Z8GPfEdMYGt9gW7vewSDJUCgkcAWleQwx32LK1kOyUIqefKi3/sPvx/A51vc+xITuhdv9
	 ukbphuOez6RYj2g1K4TI8+kSpG7X7i7pv+wlOkzEoXSs6Qnvfv3WNK/TWpQYcvAVhMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0mmw/PebDwmy8NW2Q/Nbf196p735EUIQk5Psz/o+G44=;
	b=z1tWK4+UEZEJcd9Bwei/5ALp93mEh33Aii2HL+4w2kPTWy5qtQVkYZ7Q4CsmjQON7Dff
	 YXrTInGFYtKYNGK3KVNagPmNCjH6/8yEvsPP9W8kwdOAi2YhKHlfUlqsNF/ydVpfcn1Lt
	 ImcNynt1nhVdJxNo+O8kefHkk9v4hQRNsFc9UPF+kDZNWD9Hnfn5QvVOB83/ydZ3QUApx
	 G1ywrSgJh3PSDCILNvNfdNsII2X0zMUlKX2ccVzkyEO7ipI7Dsp2Spc4GQE2GVwhkA86+
	 +rmGikiDGeGIhjzLFljtAwc/a8a+F4ZRsBR+d5sJkjOyARuVitsfb4ElasC6HGsxzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=xljyU1Ew;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF1E606A32D;
	Tue,  8 Dec 2026 21:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=xljyU1Ew
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id EB7AF14C2D6;
	Tue,  8 Dec 2026 22:14:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1796764499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0mmw/PebDwmy8NW2Q/Nbf196p735EUIQk5Psz/o+G44=;
	b=xljyU1EwZzopsipdaNk7IMDP+6ZMQOLg5by/bxY5fhJgu6+lHP1uXDUyAWFGuSEU3lTwxm
	6/+CiJbIJI+2qoqQfn+x0dueSo3xDcF+4pk8EhFxOzaIMvcTTZFIn+lCUSNzG7DkEcc9G5
	X1r8TLz12Ldc0BXa01rURvKfNAXa65F0n8vqpO5JPbvWwaE6qGhuTQXU0fcszgqFPomlMb
	pw9gkwevx1qT9qhPBTvHcWdt04rqHusqB6H4c3m0f6ABT3zuAVd0n42k4NtYNtxmNGkd4B
	kqgAoe0iSYKw/zRf5sD+8tQGJKkbgrIyHsBXEhne/w/uS1RBYSIhwa+sBjBG1g==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 51b24794;
	Tue, 8 Dec 2026 21:14:55 +0000 (UTC)
Date: Wed, 9 Dec 2026 06:14:40 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Michael Mulqueen <mike@method-b.uk>,
	David Howells <dhowells@redhat.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Pierre Barre <pierre@barre.sh>, ericvh@kernel.org, lucho@ionkov.net,
	linux_oss@crudebyte.com, v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Linux kernel regressions list <regressions@lists.linux.dev>
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
Message-ID: <axhzQFYqapjVVEUZ@codewreck.org>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
 <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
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
In-Reply-To: <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>

Thank you both!

Michael Mulqueen wrote on Mon, Dec 07, 2026 at 09:17:43PM +0000:
> I have found another facet of this bug that leads to an unrecoverable
> hang - it has existed since v6.8 and still does in mainline. I can't
> come up with a real world workload that would trigger this hang, but I
> presume you'll still want to fix since any local user with write
> permissions could use it as a DoS on the mount. Is it OK to post
> details and a reproducer for this on the public list? David's patch

I still unfortunately don't have time for 9p, but as far as I'm
concerned hangs can be made public - if you have multiple users any user
with read permission can corrupt data just by stat()ing something that's
being writen to with such a cached mount, I consider that worse than a
hang (despite the slow handling..)
If you're shy you can send it to just individuals in reply here but it's
probably easier to keep track of things if kept on the list.

> does not resolve the preexisting hang. The good news is that Pierre's
> v2 patch seems to solve the hang as well as the corruption - possibly
> worth reconsidering that approach?

That's interesting because David's patch includes Pierre's v2, so he
probably did too much?
OTOH this has dragged on long enough, if you can't see any issue with
Pierre's v2 let's get this one in and I'll ask David to submit the rest
as follow-up...

> I've found two ways that David's patch can oops (original and my
> minimal rebase):
> 
> 1. NULL pointer dereference in v9fs_vfs_getattr_dotl() - every stat on
>    cache=loose, only on unmount on other modes.
> 2. NULL folio in netfs write collection - occurs in same conditions as
>    the hang I mentioned
> 
> The 1st oops is simple enough to fix. Would it still be helpful for me
> to submit David's patch with the rebase and a fix for the 1st oops? I'm
> not sure where to start with fixing the hang or the 2nd oops.

Can't say without details, but if it's clearly in netfs code then there
are 2 possibilities:
- if the folio is becoming null we're probably not missing a ref on
folios somewhere, but we're doing something we shouldn't on a netfs req?
- or the netfs code is just missing a check at this point, but since you
say it's hard to fix that's unlikely?

But to answer the question, let's split the patches: could you send it a
two (or three if you want to separate the first oops fix) patches,
Pierre's v2 and David's diff on top of it?
As far as I can see Pierre's code is still there verbatim so that's the
right thing to do anyway, and once we have this we'll get to pick only
the first one if that still sounds appropriate and once I understand a
bit more about the issue.

Thanks,
-- 
Dominique Martinet | Asmadeus
