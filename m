Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930595;
	b=g9mhPFcRcg00eSmdDF2PGlrmSZYl61ZR0m8RmMaaiOmI5X/sW0DMDvjyOhKiWrC4nc3B
	 800YjyrxmMAcfvVL9GfzFxncvvluVfUlP1Gvq8VCzMZm5oFZeqZ8lgwyzX8BFqAsBiams
	 xF2O8TMNJEVM9OkX9cwGJYcPQA+3hoioS9ZBLKJyI7f3fZ6+PqiCAHj6mz3fxehsU5Wgm
	 pD0W4IopNaYeInQdtci0G8HjhiNOI+/D15X/M/a28UBVUV4n8O2qqvu+siejnRkEgXGjA
	 hMnMbKuxOhxE7plscG+wbR8n1waZ1vj0g+2ev5vrttx2nlcCpMFbnxbhRjnqeKJoz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ho/CUah8mrrmaM4VoXUE76MLEU0m31Fx87M7vfiTLUM=;
	b=nO0G7CJL69ffhkXPi3RWPx9WjfJ18LeEH10xMnkAdu6XCVFT0+w6LeYVgXH85DZEMdKs
	 mUQVnB5MZHnHB2hEhmr2Ba0HPX+iojhug82q4YMURtmzyF6w+iG85cOssrgNRV0xBoaqb
	 nHG/6X2IxmAyUqpidKukVOkDuo62iCgPbkP6dghXMmgKrx+eLg4XqOr0SXz4JuZZ/OWzq
	 gOfvCnyf9rMi7J37Dua5b+Rfy+rEajwGVYV2h7Q4PzQOwpnNl3f4Mx9klga96UuQRKpDP
	 YNfmjIyCDWO8IiBPWS+zmqIUIjB1af6YpYCrq2iXLIgIzjT0o+VESQJOVTkm4ORbVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwNysMKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E965606A31A
	for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 09:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwNysMKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFB01F000D9;
	Tue, 22 Dec 2026 09:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930595;
	bh=Ho/CUah8mrrmaM4VoXUE76MLEU0m31Fx87M7vfiTLUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nwNysMKVZgYqObTSVQTmGr+vgfvlatodbyj1KunkrISomJT2TN36/lvJxG16iKtMb
	 l4VSpz5UTTo/WurkHMFmazW/igA9BRMIGCpD/Q0/iPtqNC3pbCTpDhHP3YV5bn0vmv
	 jpqM210P7zVTV7R0dHsAiSvEpysLmeMATaIi5KWD/J5UEBhFTLv6wrjyB3/6hmMOob
	 Mu9WJ/uE6ZiwG0T3l6kb9XMLD/EX4Ad9tMStTyjJndapID1Z/ahqZwEI+CItxsydst
	 ruUGWPDOrXhwM9Cg3/t+1DX2ikq8JiuYtJRPymGoCfU0vOYjtzN9b/3o/2+N9ofOdC
	 FUTbZ/FjvQKdw==
Message-ID: <sashiko-outbox-284049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] 9p/xen: don't read the ring order back from the
 shared page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammed Alquraini" <mohammed.saad.alquraini@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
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
Date: Tue, 22 Dec 2026 09:09:54 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222085713.3469=
8-1-mohammed.saad.alquraini@gmail.com
