Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731688;
	b=QUyDGQh6T01tuUPnBrM+aSwmruCngdvv4z6wnvig78fi7BGqVyB92MV+K5dHWsQwxFCP
	 CR16Pe6MeiAe4sxc6FxnbuMaVOSgvrTGtMV6A4k3UXjCUCG00XZP/WODgh4ywQIhaArci
	 XLLlavSmvTWDKISCk7w8rYAOMhk/AFXyae3LwY41z6v3FvMDfzMpZOj3KoQTXGtP3Drov
	 wk1ksr1PWGcmw/n0QtLIqwObesM7ct6P0q6RXLKUN4L/xhu8iQQjCgpLJiZeyvlITY18t
	 0goMArEg+g+r6tbhz2S+MO+xF7JJmE5tSWYrbCN6nqGxbKz6MzUlcok0hrhXCWbeL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731688;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m5UIbdEWORFFiAk+UyRMmzO4/v2ZS8//I+oYJ4UhjfQ=;
	b=DY45utuJLoAWpXprkspRjTugI7Bv6ZF2coHU6nrIdy/9QQOMcsLE0DNgB+XVZeFI2+iw
	 l1SNMPzoc/d/8FNjjZxpzdm6/ALLdEMUNvN1joh5OGZ0S5rmMZjNsnU2JsLNJwyHD3roV
	 QLt1M/HabPyFkEexxBzYKjWaAuNGDQpH/TaPJyclB8Y/4BSgi+SddKCmbFz48XFOsa4d9
	 fSKqz9lgdHuIoVJXki9khsUp30fV0KdAUUkLxXbvqXjpsfTXhWcuNSNuNXFihZNXHKAdr
	 5Qz5jBvOS67tmIG+AsR0z+nqKoTM4meqmxY7Bt8Yd0LCtoEHqOepY0/+X6NsNpSxqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=oXRn8VwK;
	arc=none smtp.remote-ip=95.215.58.82
Received: from out-82.mta1.migadu.com (out-82.mta1.migadu.com [95.215.58.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3B7606A31F
	for <v9fs@lists.linux.dev>; Thu, 31 Dec 2026 15:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=oXRn8VwK
X-Envelope-To: v9fs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=R/6GayVXDDXOeXcJ0yzjQRL7/M2L2A1+zw56YRQKjIk=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798731685; v=1; x=1799336485;
 b=oXRn8VwKXonQn5szrJkaVoGY+/F2gqdYMtRbx1NfBcwpO+alIDPmZsVz7fNJKpVMHQv6N6hk
 HzH0ZKJ3xrYGogEOSjkz/T/G34JkBkw62q93gOrC+A4OEpY97CRVSoaKOrQ/7N0X2p54jfzKFjN
 r8MIVHWLjohPdaZEdzTnJUG1zdJ07ZIEhP/U2mpciKmOu/KnwXdZ8oIdyLnbuREVLtSFnP6MxUo
 RctEcuFeQMFMIyq9tvtB7UweJG7hgqbCFx8B2PIHRxcXbt77Aaky05aL7dS//NQ/ZL96BceO5oA
 0Jy8HOzdwKDIRfwXv6TaHgODEBqIHPa9p0WUQpMntYyzw==
X-Envelope-To: v9fs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id acd5cf64d23027f3;
	Thu, 31 Dec 2026 15:41:24 +0000
X-Mizu-Trace-ID: acd5cf64d23027f3
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	chenxiaosong@chenxiaosong.com,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH v2 0/1] net/9p: batch bvec pages in zero-copy reads and writes
Date: Thu, 31 Dec 2026 15:41:08 +0000
Message-ID: <20261231154109.1750431-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

v1 -> v2: Account for virtqueue size and header SG entries.

ChenXiaoSong (1):
  net/9p: batch bvec pages in zero-copy reads and writes

 net/9p/trans_virtio.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

-- 
2.56.1

