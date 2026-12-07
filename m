Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678260;
	b=iVAT7IVkWiYA6JpGFXELxAskoXs5Qu5rqMuPYMdx1A3GuTO6chaU9TyluNteqi50CW2C
	 Z1Y5nConqfNSGMD1+kGxzOoVkWTrTuVagh6JQCcwv7AfA53lZtkRelZ1u7B2dHi31kF7Z
	 S9SWhnOwAV+Hhjin0hQKmp6S1SZi+NMxjloaVpvS+fZTTqAwHqM/Fk7/WQWCO/4AfHcj6
	 OE4mW6R9gEXVSrGIk3kcSnYy4cmOnEa6qooyCph2ORWE8geHtXA0/svCGztgWolT2ORrQ
	 Ke1oolJ9OHRVLVsevU3eLC1dG/+X9DpSFZp8unJq1NF82g0YGrJazp0kkRFmdtbQfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
	b=XfjEevpbwKJRFN6DUMU2ahwH5/tjjt1bPr+D1oV3DF4OZTtXrbQbzgqIafANxry01qhd
	 7yVHN646MfrMOwHPElug4XjsmGxFDtziNtsACfBfaiWmV2WE6csRqLJ6fx7ZmWjhC0FCw
	 k1kNHUCQvrj7/GZkF0N6eseV8KHiPsyqWLFRXEJQcqY2F61ZK1cfp8RB/qvVRm8cyAzmx
	 mR+o2D/KClYL7/0Q4xb/EZpU6Vz3VAqVn6KPZQIRJt9zEew/QL6hR243yFCCn3OnLcqPI
	 CC7tKXovlVThYQ9AGvoH1cpWuA+qkGuUi+BCRmxa0QnRRX/Nttr1ybFvecF5+idSY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=LQ7SxjFi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835C9606A32D
	for <v9fs@lists.linux.dev>; Mon,  7 Dec 2026 21:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=LQ7SxjFi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3534229f8f.2
        for <v9fs@lists.linux.dev>; Mon, 07 Dec 2026 13:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1796678259; x=1797283059; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=LQ7SxjFiwhGcBnWHCju+SwmtZkp6f3i9ImqrNHKwdd+71jKf+mDmyoUNnv6luo4gIz
         Ccvk7AxfXjUk8/Ab/PRsZxzpbNiXVfAPRqmVwTPprnqg3658XYcck+SO7KaJ7kRTTikG
         I4l13d6y0X9stIK3xQXRUP1797bIWU/OUxfAc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678259; x=1797283059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=ZBfGF/0UjFx0bYdtsJltRFmRvKKFbmK5cuTzzAiDCFkqw7ApABuCiQrU7PEz3DUo/l
         bvE0bhGN34T7GLOQaAipd0eOtVL41toVWPI1Xn2VjERvZJ+u0dN4uKc2R7LS68MWb1AT
         MpK4CecBZ0gdrsIEBXehDu5pyPHCVynJcvncrW7OMltgGHmvan9d67bTBwCGv2BczUFT
         E18XpehAeHMSbQlxrqQs03rs8EYXg9Os3qfCmA/K03U+8/CTYjjR7+uy95CFVkkb3D+X
         9Ev2WMQXApJGaTrdUV61pgSMjx5xtncrZhHcKCphjTbo8kxbaQXEvB3Kl8LHGnxj3GIT
         hCDA==
X-Forwarded-Encrypted: i=1; AL+hErFy2SX0e/8s5q+A3dB/v8yuPuXRR/IJOCuAh99JA9/xe5WLknXGDzlO3DijJVdWqxzGJu6c@lists.linux.dev
X-Gm-Message-State: AB4q+uEMA5au3UqNiVn8PiVw2mpVAXQ6L/8Kp3Djm7Q+ufj8RPhTIgWJ
	i1KBLhJBXUwWTQfeBRCvADjNpn4MCZIKxrsx90bK0+4FFPr14KXQOzsCfaZ0np9AST8=
X-Gm-Gg: AZFdTZfkf4oSFMWACwKGbmQK4gHE2ZB+NRdptvKcB8tdT3iaBmlIcujbNk3tmfeAp6f
	YcKnGWvP5UqbpaQwGNANNU39W6bmHOSHFeqfkzGHpZekjOG4muPbfosrf7klyGg4taamBund12I
	OhrOZzmHNiYsv8cwNQBOolTuOoHNjvbj1ZoFJiIZumjbBpJlGP3XPSzweRViNawpDaTaN0vm89B
	HGyAKdRhv5tBCdiEYTB/27iQtaR14+Zh6GAwM8nOFGZToJ7+mBZBPISymgRAVKh/xu6MKwQCha8
	W/y/gmJosJWeSPfWV4DA+QZRFwm0yaVId9UCYH1LUnb7SOUWvU5AMfrsiwfJ/7FUBsHwUCWatMK
	lmLtTO1dyKXz3MyVXJ61bpmxgvUp5IhotJgYvZ28IJJo/Y4JZdL+QQ73ptG28mKFxQ5JWPJyKTd
	qBRkTzczoyVREGA8L1cWT5r0WNvxJSJpVIPc6tKYjEUcV6KDMholvnSVXXiWRu9NXyCl5rPf7jg
	agobnrtJherZXTM60yIpAkX+Nin0c9fAucjHpGxfOCQbTiCWPMkF2uzrrai2hNWfhNoqnexS0C0
	OkzAc/jVDkXF2rW6l71pJ+Nvuiv3XCvyU1fF6Ku6qlXuG9Bqx8EwdFzbL+3EvCd/IzMZkqcWHla
	vQqsyM2Pf+5SDOebH0WZJ+IiTXmoSiJLDn4cwLs7fTD4=
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4d1ea1d5f47mr17887915f8f.33.1796678258794;
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm4866170f8f.58.2026.12.07.13.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Message-ID: <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
Date: Mon, 7 Dec 2026 21:17:43 +0000
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Dominique Martinet <asmadeus@codewreck.org>
Cc: David Howells <dhowells@redhat.com>, Pierre Barre <pierre@barre.sh>,
 ericvh@kernel.org, lucho@ionkov.net, linux_oss@crudebyte.com,
 v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Thorsten and Dominique,

On Mon, 7 Dec 2026 at 11:23, Thorsten Leemhuis wrote:

> Michael, Dominique below mentioned that it was helpful if you could
> post the forwarded patch from David (and I guess ideally with a
> tested-by). Could you do that maybe?

Thanks for the nudge, I got part way through digging into this more
thoroughly, it all got rather more complicated and then I got busy with
other things.

I have found another facet of this bug that leads to an unrecoverable
hang - it has existed since v6.8 and still does in mainline. I can't
come up with a real world workload that would trigger this hang, but I
presume you'll still want to fix since any local user with write
permissions could use it as a DoS on the mount. Is it OK to post
details and a reproducer for this on the public list? David's patch
does not resolve the preexisting hang. The good news is that Pierre's
v2 patch seems to solve the hang as well as the corruption - possibly
worth reconsidering that approach?

I've found two ways that David's patch can oops (original and my
minimal rebase):

1. NULL pointer dereference in v9fs_vfs_getattr_dotl() - every stat on
   cache=loose, only on unmount on other modes.
2. NULL folio in netfs write collection - occurs in same conditions as
   the hang I mentioned

The 1st oops is simple enough to fix. Would it still be helpful for me
to submit David's patch with the rebase and a fix for the 1st oops? I'm
not sure where to start with fixing the hang or the 2nd oops.

On Wed, 18 Nov 2026 at 13:45, Dominique Martinet wrote:

> I expect this isn't making more noise because applications
> generally don't stat what they're doing but also that cache modes aren't
> default so probably aren't used all that much...

Agreed. The project I'm working on is a development sandbox, and it
turns out that all sorts of dev tooling makes assumptions that break
without the behaviour that cache=mmap unlocks, so I'm probably stressing
the lightly trodden paths.  But for the record, this can be triggered
in more realistic ways, my reproducer only does it that way to make
it simple and reliably reproducible. You can trigger this bug with a
mount-side O_APPEND writer process and a mount-side tail -f (polling as
it does by default on 9p). SQLite can trigger this as a single process
because it stats itself a lot.

Cheers,
Mike
