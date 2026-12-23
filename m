Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003087;
	b=dddNA4AkFYKn4oVbNzFyEPJkk4nryc9zMGEzw2hOlstY5UrM/zxWgMnX0kO0Z7cljZtd
	 JXQ1Xv71+uhuyBinAWI6ZjcaZEwiJKXsgj2bi2uMHayaTDjT6w/6FRH8uGXiGLA18K3fP
	 grSQOpukSr15wQMs6iBUl4TCDAcKVCde9Vwq8kTWsaf+BYA/Cwt/qCmezQOY83104D0pC
	 58gVf0eTqSJ06JbHdPnXBUQDbK2k8vhxOwyinhMhVIT/5mzbhypodhansFyCUNMx/PGIh
	 7BHKys/H2NxzBSCWChyc7Q7LDkZ2OtBINaqO6fk7mqqOOPatbFpvf/BMykbQU0vyaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003087;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8c5xmxCLWPEmnDJMEIP1GM9/IDAlIAdcKW1YvfkZgcA=;
	b=2LwOBTOC+EMFnPggPGku0XlsR72AEByI1LGrzIoc9Pd8GYTj8d2sX8VbPP2ZKLyxD6gM
	 zkZ8ofBKADi7jfVmKiA4SiduKvl9vYQa+ZeCoSyM7iUoq1LREei1USRqhC50pm4pfL7ka
	 Rsuo7YL06y+G/0YaOgUb4GnPAbdNRypLzSxuRu6Xy3JhfeJV9U39WG6Dsn2JQgyuQ14bj
	 A3EBt6afg6EIOyGmCHykGr1FaZv0WDUspOwjdSOcXOMaZJtiru+IYzBwbYcEXrBQj4BSt
	 QXx0DQ+LaRGmJud8IYUQ9eBwiz3YcYwrVks12IuaLxMD5SyMuMzKa+o1dad0wZqy3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R2WbSExv;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA58606A31A
	for <v9fs@lists.linux.dev>; Wed, 23 Dec 2026 05:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R2WbSExv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8c
	5xmxCLWPEmnDJMEIP1GM9/IDAlIAdcKW1YvfkZgcA=; b=R2WbSExv3AtFLgXHEf
	AHQOApUJ30barJQFxCmL1dLe9rGEOHHECG2aWVGehDh6vYvJJAQYIMbDgWBqqFxR
	19/gf5cUDaWg/Kr/46Oy37ec7WjnoloAMGUzudZRs6AxbBGw2k/22no/YBtKkEUh
	DwgglbVjDpSd0USnIACMyH1rE=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3P3xqWStrHQDCQg--.41118S2;
	Wed, 23 Dec 2026 13:17:30 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev
Subject: [PATCH] 9p: validate Rwalk qid count before allocating
Date: Wed, 23 Dec 2026 05:17:30 +0000
Message-Id: <20261223051730.632411-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3P3xqWStrHQDCQg--.41118S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1kKFyxWF13Jr1xur1Dtrb_yoW8Aw4kpF
	WF93s5tF45t39Fvws2k3W8W3Wfurs5GF45G3yvqr1SvF9xtrn5KanrKw1Y9ayUWF4rCr4F
	qryqqa1Svw1vq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFMKtUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gsWJGsrWWtboQAA3D

A 9P server can return an Rwalk response whose 16-bit QID count is much larger
than the QID payload present in the PDU. p9pdu_vreadf() currently allocates an
array using that count before attempting to read any QIDs. A 9-byte Rwalk with
nwqid set to 65535 therefore triggers a 1,048,560-byte allocation before the
first QID read fails with -EFAULT.

Check that the remaining PDU contains a complete 13-byte wire QID for every
advertised entry before allocating the array.

Fixes: ace51c4dd2f9 ("9p: add new protocol support code")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: A deterministic KUnit parser case and a fake 9P/TCP end-to-end run
        using a 9-byte Rwalk with nwqid=65535 and no QID payload. The baseline
        allocated 1,048,560 bytes before returning -EFAULT; the fixed parser
        returned -EFAULT before the allocation. The x86-64 build and strict
        checkpatch.pl passed.
Patch: https://gist.github.com/shaos26/86fdbfe2a011ee5a0c6065f300975682

 net/9p/protocol.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/9p/protocol.c b/net/9p/protocol.c
index d4335884e0c08..cfd83c06fd8a3 100644
--- a/net/9p/protocol.c
+++ b/net/9p/protocol.c
@@ -27,6 +27,8 @@
 #define P9_STRLEN(s) \
 	(2 + min_t(size_t, s ? strlen(s) : 0, USHRT_MAX))
 
+#define P9_QID_WIRE_SIZE (sizeof(u8) + sizeof(__le32) + sizeof(__le64))
+
 /**
  * p9_msg_buf_size - Returns a buffer size sufficiently large to hold the
  * intended 9p message.
@@ -450,6 +452,12 @@ p9pdu_vreadf(struct p9_fcall *pdu, int proto_version, const char *fmt,
 				errcode =
 				    p9pdu_readf(pdu, proto_version, "w", nwqid);
 				if (!errcode) {
+					if (*nwqid > (pdu->size - pdu->offset) /
+					    P9_QID_WIRE_SIZE) {
+						errcode = -EFAULT;
+						break;
+					}
+
 					*wqids =
 					    kmalloc_objs(struct p9_qid, *nwqid,
 							 GFP_NOFS);

