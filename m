Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699678;
	b=A01r6Rp9px1x0mJ+kNz117eeiB9I0lssch5BxKffc3hJHBbU1H6bbbwolyucU50UDcJv
	 UG1+rtbUK+KwAtAZG7i7Qn2GtAhcI4BsYSAoyQCTORSsv7EHQz0amHHwGaqjteuOGo1t/
	 5RIgTzvOaS023HNXOrZHyBbQFo7/Vgb4K0y2uTO+NHFQtOSZjPUX0TNtmBQJp0wgGaq5k
	 3hgVOIzjAf9lv8q0Sorrq294AGo9DPXjj8ertdIn+kiV/EfLI3fi/NzQCDPWLSuT1zRID
	 U40vffqlauAXaVm2sCnx5fZ4C+0Aw+X5PximmCKHpUozzLMBzM3wDfPNL/xUVBJmKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kABhqNK+w4pmsRPYwVtyeKjcmbupXXZ40bFvBOF3iyg=;
	b=nKSVXX6diy9/9gCfjuLu2HBg0aOHXoF2TG2UNwKhBLwMaFgOeOO1c8/WzHvwvimpIHUP
	 2qTYPWYgPuL4639Ha8n4jCDfAhOLsAYRahKLzS4v+J4l3wC2Xqjsmrn17zfIKJ9+29IFd
	 PDood+t50zlQZaNJymbAoxzdsWjKmVMrhFRsOj1t7zBkaxClPOQ6+wCmjhUwRUBN4Fr/7
	 ihP2GvaxpYQhiPrY6HuitY9tE/O4SyB4SvZLttwoxYKSK4PozhZ6IAtnCj5lDcJXNr4TZ
	 P2sRUhIUNFQTFe118e4RE6phSdf93qymGQ6pG8ltGX6wGBpR5J8Svg6hdlG8pvMyXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuXLvgJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A61606A333
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 17:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuXLvgJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA481F000DA;
	Sat, 19 Dec 2026 17:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699678;
	bh=kABhqNK+w4pmsRPYwVtyeKjcmbupXXZ40bFvBOF3iyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BuXLvgJQkjd0sXnpyTeqS+/97d6ot8bnMLXVbZbK93e/4CGEjsSo52Q7M4Kke0o6n
	 FjQwskznIsw2fR4aTWbeBOPtHuYn8xp9RafPr45Q98e55j4R8wPfb70FLlwFVMaTrQ
	 0T4+5j0/bltDvQU+0/VCBY2qZdvxredNUr0Z5U1DdrvKJoGH3bQB9k59V5UMD/oWHx
	 JN7mTQjWM4QQP1w964dMA55tvo6NfchqKORfFsfww1ynDs+2Kzae0hMKw5aD7ZbfQH
	 mFj8irw+0ysa2RfBfdj1fZKLUv61OS3McnYAPSsUruMKPIl9Tg4Nx8DRBfVTRs0Bff
	 shlEU2ocxA08w==
Message-ID: <sashiko-outbox-279698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] 9p/rdma: fix receive buffer leak and interrupted
 wait disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <cover.1797697004.git.zong.carry@gmail.com>
References: <cover.1797697004.git.zong.carry@gmail.com>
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
Date: Sat, 19 Dec 2026 17:01:17 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("9p/rdma: return -ERESTARTSYS when semaphore wait is..."): 4
  potential issues (2 High, 2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797697004.gi=
t.zong.carry@gmail.com
