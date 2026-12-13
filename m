Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144309;
	b=45XfR7zsOabJ7nACV8Vwi/H9f/gyo9GpjykH5wSuF1Lia/15A/ihTF4QQB8RSBrSjqgt
	 xdVHaFoW8qW0S17ZxE4KvTGFaD8CHS8No2yiloOlqB6LQXMqpj04IeVEQZ9sryGQdXeIT
	 SQv1OgNC7VJ2nqhmVbmETKTsGHE/mefCJfpIBPinSmOpR9V4SDsYJ7CfkcTurIUXlFrY4
	 sc45Ykqyg/SfqP5LVFzLOwnb3vooWPAGvPfZjVRa7dWz65OJSgcf6ZfR7kgPW3q4YKRgH
	 6sbJ0Dc2wuWCk42IN9ECMxKt1Lk+bIE0Eu0D1/NFBnp4yXl8av2cq6ycRRHdueYj7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tNHXLkQsNzXf+Owlo0oSn9Su8pY1gkppwZ26gS1MXkI=;
	b=B98ULGHppLD4rdjvZMbDIifJvbQ1P2aFDG4YK2zA0gx/SloT0Ron00KVKbW0XB6eR0IR
	 3E7SzMs1LQ2eRzLO4wVEfd3g8eRzsyFyU5D9XFQEXmGRgu+CwH1TRK82m8yXirLrHPcW9
	 9uIyEMrNhceBbUKA6DuXB3P/5qVqNqORGoLfQiYJZ5ofFUWHzldfx0CYeSjw1ydTqfJS7
	 f9KksDnXpCjwmX7qSEDVwcPdpB5DUyLbAH6/oW3VObutr2t4LbqFx45gt6PR55DCnTaLo
	 KbghNkHasfQ4GUTMWgsCgdx6kdOMrEkljy8pk6LE0JphMdMOTxOD+Lou2nSOAnswPNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gt6ZO/cO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC4D606A31D
	for <v9fs@lists.linux.dev>; Sun, 13 Dec 2026 06:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt6ZO/cO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF68B1F00936;
	Sun, 13 Dec 2026 06:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144309;
	bh=tNHXLkQsNzXf+Owlo0oSn9Su8pY1gkppwZ26gS1MXkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gt6ZO/cOvpDTx2TYeKBqVTGCx17MvBi2Fg5xbSEh9MRDLFR0m2TJqEFZvgT5OTxIZ
	 nsJc0kfmB5R6aMJ0c1/d4FSLeeKbZr9TpH0Bt8haxhfohSxzjSWZlr3fX0NRfVn6/m
	 cxyjFacNNbe0vmDDx9i1zsywJaW8NhWbEcE3Nw+xZSJfg+AOlAdw36JsKIKCMyHs/Y
	 /2iAbULqFjwF0y7i55RHqWJfFVwlXoVgB8B4HrZvLQX+ZFtU6nTStdFAYnT2QnF56V
	 qXlqycvOD0QpMsPeOia9zTBtS/eDq4gl6ZN3fXLKD9/JGjSApEgsVtMnptdpkwGHbr
	 TnYGjDQh+Q8VQ==
Message-ID: <sashiko-outbox-266368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/xen: don't trust the ring order and data grant refs
 from the backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261213063613.1523581-2-oss.patchbox@gmail.com>
References: <20261213063613.1523581-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 06:45:07 +0000

> The data interface page is granted to the backend writable, and the
> frontend keeps the ring order and the data grant refs only in that page.
> The data path sizes the rings from intf->ring_order, and teardown reads
> both back to end the data grants and to free the data pages.  A
> malicious backend can rewrite them, so the frontend copies past the data
> rings, ends other grants, or frees pages the backend can still map.
>=20
> Keep private copies of the order and the refs, and use those instead.
>=20
> Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
> Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213063613.1523=
581-2-oss.patchbox@gmail.com?part=3D1
