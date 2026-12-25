Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232084;
	b=gWhnxJKuVtU0PH7dlCRF/Gf2hf8vTsjFT6ppL22AVMUHJRB4b5Y0b0FDGk55HhLSVOIt
	 UriSPQeDJaP2FnLB6vWYPuY6JH3HfBsUijq2/2maYMe4BadBxWnGGuW4Cs1PDhKkSDvQ1
	 e+fBBO2elC/LKMl5ohCi+ig33TYxdm2NhdkfCUwZJ6cGu2A/aIJ48pbxZIzNO8XSNeBvX
	 sKfqAzDVHyhAQUJDp+iMWgikwhd9nX7lFVnS4NwVjHyrWhEcF3VciMXPVWyl/aeGC9mDt
	 KtgvbhWPM77JwYVTTHsqM98WbNET7+zbEFDpjakZAutYavpx2/b2+fkcTVRqMlgGr3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232084;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SIYsR7SKgYCioxmWAdc4fiL4bw6i4KsDtjJVGKJYpik=;
	b=wUwsROCm/LdbI3rs0eL7fqf3y54zPfR3880mYLEcPxYu7Y5uRnVn916CKK8DMTx4Vemv
	 5MEvdX3Vb5ZwSd+Z+C9SkZW1oe8F3q9Sird52eEtRTVSa1B1ZcGxT3dp39VPqAyHsCWsh
	 juIVNMHQQhk1LANigLBtyziWk6Qqz5UBZFUkpaaHiNJnP65nLtNFzKCDRo+mrWAb+mc4F
	 S1N1sT/v5H4bUAU5AyHhhHVXZ23nEz+nqEimElfH67Fbf1z2yOSGTN0LjUklsj+uVYKrj
	 PbeCWMZ3buqvfW6YSJOrflTIOPJFWPFv8bG9c0QiSCgHlKXdLjFTOVYrLaFhOT8Qtvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Mapm9Q6v;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OVk6fLzQ;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1D6606A336
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 20:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Mapm9Q6v;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OVk6fLzQ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D4C4D1400291
	for <v9fs@lists.linux.dev>; Fri, 25 Dec 2026 15:54:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 25 Dec 2026 15:54:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798232082;
	 x=1798318482; bh=SIYsR7SKgYCioxmWAdc4fiL4bw6i4KsDtjJVGKJYpik=; b=
	Mapm9Q6vfKphjSWLuugqFicOgydYsq8DSWTGdAvtJgVLsYzD5ayrql7MgXQHcy0Q
	EeDBwlFBe3eVcorcAEdl+tFaKfzVyFXQOaA9kwPCoIXKzeEUUPC6QYUSXHRUDs0f
	bbBWHhzxPjHAHrEU7Y0l67okErVjpk66By8S/8peT3w+aWUq+kMO0cY382BSWpUz
	Onlgbnu3LBO50zsXHJLHmtVvmdkCW7UAVqZN6AQ97x0aOglaEvhkTntn1KUa7meT
	ViXN32rZGW+xgj5GeVAaHgBhJxrcB4xRln4SRNQ+me+Bj0PdBqU/EulG25SpGn63
	JqXpZNFraRO9V/w48qHsug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798232082; x=
	1798318482; bh=SIYsR7SKgYCioxmWAdc4fiL4bw6i4KsDtjJVGKJYpik=; b=O
	Vk6fLzQmoTUmZE9tvNQUKOerCcC+HeDKaYPR03v+KIBr+fN4T/bA0FzRPB3v/2x4
	H6BRbmHvmmFnLntRVMulRMfyJH5FHBUjFCxz845Wfa5e2MkHtp/NrSQ3AzSKqRFh
	PlrJ7Z4mcTeLcq3apbch6Pwzx6OywFQ1lOGqvVvFWjMuPuOOrKpkw/64pCVboWvR
	npouE1tzS4oGAVIG32Yk7iHGNUlmT4FahEkzu0e/Qc+yNKun1ascOQLlsxQAEa7o
	XmqpAPJQscvJ+mN+uSj/sxFIuFVoKVAGLEofQzTTo5L+oLq33wGDDFYzxKa3ceRN
	LIA9SwoL9ApoXDMOMj68w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798232082; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=; rt=PHY5ZnNAbGlzdHMubGludXguZGV2Pg==;
	s=fm1:rsa-sha256:lo5HD2iICXDpdKh3yLWZlITo84GQBLZ/8QOPspFEO7y5Fkd
	xNXGsC3a36sRRzRbWnMwclxOTUIfTbGHrGSGQKNqZNVENig6l44z3keJmyKlLHBg
	Q69sU220hCHU0GlbfMIl4lHzAVbhRytF9tYGv6aMd3P49kxM8C8UTKNnsN4wV1wA
	NUXM2cwveWvXydMN3AcSCESo5Lfb5s49Kk0t7Ew0hOQWpRohLdYoMul+6xuFkDWq
	VvYZ2LWwpr3RQ56SRx1IlDXAr1f0JsZAsfUjSS06TCTIiHrUXnZ/522sRLlubjaa
	i9naa2PhDgtlvGSZL+2y8M4FzkFFt3ZsciSr2QA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:LJj7wzjouTH2wr8xLZlU3YaUviklAh2/9+KShUaJoQg=:OGnQ6X0Jd9ymqQwlD1DfiKEBgGnhUcMkinyB0paLSD4=;
X-ME-Sender: <xms:Edgua4Ybix0H4WQqJ1sMTGi69XHDIF2mVH8THNWw3zNzWlNX_qnz3g>
    <xme:Edgua9Y5Zpc_kA0Hkpi-86gA4ue_9BBXlBgHt_YevnbXBamIo4tWXs6pHwnWSA7ep
    KTovRYkd69bWDUpkP5_CEeN6ji8L8sdizTLZ3n26DJ7_Am-rVfZWnbt>
X-ME-Received: <xmr:Edgua5lyA1wmeMGglMPkMXO0fXytQWae4caZ6MJpV1jOyqt8W6T8CYMi9-56bS6aZk8rrS7mU8qd6Gg2-g>
X-ME-Proxy-Cause: dmFkZTGw0VKYNet9SJx1LnxbjNhx5o44qYETWAbFX3yTrPmF6jCiAXc+o8s0CX0juqU+O4
    t+6Pj0TAv6Ck6+u0RSwzOuyqpj+E0Mtg42MePlLT1QRFD9XTVM2bnWkAgskMEodjJHM1Yt
    qs4/TUzXISCLtoJDKhMVM5fisJF1u4kp5ouFY1gctuZl6pBZ5GFsQWyGq1MdTGp93FCXW9
    77SAyukxjbVgt+T4e54nPuPN3Kwgn3bVtfuiZ5vdJIC3TdDzpi2994YeMfTOlTDoJlZbSa
    PAyuI/qmZLRpe1XzgQxrf/bEuwEfMnMU8OnOhdKWs1uvzmnHlvi1lgjNnK33+ttoFXowS3
    +0JvEKd5d35ehy+B8hwGhBcZiqmrJbT4e4o56Rk1gwHcgMZiT54olL1cSVbDxCyDxtHIh+
    U5UH30IaliUKQBePGqnUGE0rhESCpMVzZMYLQ2gbq1IGPnjzqrx8DuWwpO0YH72RnOKklK
    OMS0mYujL4AgmOcZQVegPzk1XWgWSldftGh18SPJasznOWaxFGaSFKuGkmOe+C9shfw7SB
    cIsu0BfoIwuDH9b1RSIzNOeXYjEHdfPj3PiOalzmckYaGhvojSL7XLOYCujJ6iEHgtzBnC
    onyWpxe6QA3ffwhIBG3cBAS8IGEL3j36UJVcRpza8+k0RaAMYo3UQv4oiV2Q
X-ME-Proxy: <xmx:Edguaw0_MXqpqSzmt1gZTJ28UG07z3CuKoksw1aVnkEJB8vcu4UEYQ>
    <xmx:Edguax3XXC4Lr4pchpY0H5SVEWomPjHonNtKz49XATeMa3Aa_pqOKg>
    <xmx:Edgua6qFO87vCHDE8QcD4spNVNbMuVAHtysFhaNC3ACiHQK3uiNJpw>
    <xmx:Edgua1h6RHVDp0-rhAvGgR2QETX6zOyvj8fc5moGhZfYhh7ljTEKpA>
    <xmx:Etgua9rjoCw6Pirjc1RtQItI_FeZ-zXLMBkHqnmUG3-XRbRXsPRfiqtt>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 15:54:40 -0500 (EST)
Message-ID: <b78e90ce-23cf-43de-9627-71a905e461a6@maowtm.org>
Date: Fri, 25 Dec 2026 20:54:37 +0000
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
Subject: Re: [PATCH] fs/9p: Also drop APPEND for O_RDWR opens when writeback
 cache is used
To: Dominique Martinet <asmadeus@codewreck.org>,
 Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Eric Van Hensbergen <ericvh@kernel.org>,
 Latchesar Ionkov <lucho@ionkov.net>,
 Christian Schoenebeck <linux_oss@crudebyte.com>, v9fs@lists.linux.dev,
 linux-kernel@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>
References: <OS3PR01MB1025110F9268C45CC05DCF0DAE725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <OS3PR01MB102513C24A5377E3D71036DC0E725A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <ay6SigX6XootTlks@codewreck.org>
Content-Language: en-US
From: Tingmao Wang <m@maowtm.org>
In-Reply-To: <ay6SigX6XootTlks@codewreck.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 15:58, Dominique Martinet wrote:
> Jiaming Fan wrote on Fri, Dec 25, 2026 at 09:07:03AM +0000:
>>> Commit a63dd8fd1379 ("fs/9p: Don't open remote file with APPEND mode when
>>> writeback cache is used") only handles O_WRONLY. If a file is opened with
>>> O_RDWR | O_APPEND, for example by fopen("a+"), APPEND is still passed to
>>> the server.
>>>
>>> This corrupts files with QEMU as the server. QEMU opens the file with
>>> O_APPEND, and pwrite() on such a file ignores the offset on Linux, so
>>> writeback of a cached page goes to the end of the file instead of where
>>> the page belongs. With cache=mmap, on a new file:
>>>
>>>   write "one\n", fsync, write "two\n", fsync
>>>
>>>   expected: one\ntwo\n
>>>   got:      one\none\ntwo\n
>>>
>>> Drop APPEND for O_RDWR too. If the server refuses that open,
>>> v9fs_file_open() retries with the original flags, same as for O_WRONLY.
>>>
>>> Fixes: 4eb3117888a9 ("fs/9p: Rework cache modes and add new options to Documentation")
>>
>> Thanks sashiko bot, this fixes are wrong
>>
>> So, Dominique, what do you think?
>>
>> Is this worth fixing, and does dropping APPEND for O_RDWR too look ok to you?
>>
>> If this approach is ok, I will post polished v2
> 
> I don't really care about the fixes tag (didn't check but both commits
> got in around the same time so it'll get picked up with same versions),
> but the [high] priority comment is correct (I think, from <2 mins
> looking at it), and the current fix for O_WRONLY was bad wrt direct/sync
> IO, so please send two commits for v2:
> - one to only disable O_APPEND if P9L_DIRECT/NOWRITECACHE isn't set (see 
> v9fs_fid_add_modes()) and
> - one for O_RDWR (which is indeed something that needs to be fixed, so
> thank you for the patch!)

Hi Dominique, Jiaming,

I had a bit of a think and back-and-forth with LLM about this.  I think
while keeping O_APPEND in O_DIRECT / O_D?SYNC mode is probably the most
correct in terms of semantics (it also allows multiple clients to all
append correctly), it does open up the edge case where the same file
is opened with and without O_DIRECT/O_SYNC at the same time by either the
same or different processes.  In that case we might end up using the
O_APPEND fid to writeback our page cache, thus potentially duplicating old
data.  For example:

    fd1 = open("file", O_RDWR | O_CREAT | O_APPEND, 0600);
    write(fd1, "1234", 4);
    fsync(fd1);
    write(fd1, "5678", 4);
    fd2 = open("file", O_RDWR | O_DIRECT | O_APPEND);
    close(fd1);
    close(fd2);
    file becomes: 123412345678

Also, it turns out that when we have cached new pages at the end of a file
that we haven't sent to the server yet, if another O_DIRECT/O_SYNC +
O_APPEND FD is opened and a write is done on it, we immediately send out
that write without flushing any those earlier pages, thus causing the
server to write our newly appended data to an incorrect offset within the
file.  This was tested with a kernel that contains the fixes in [1] (which
is itself correct - without it we have another problem), and with
cache=mmap.  For example:

    fd1 = open("file", O_RDWR | O_CREAT | O_SYNC | O_APPEND, 0600);
    fd2 = open("file", O_RDWR | O_APPEND, 0600);
    write(fd2, "a" x 4096, 4096);
    write(fd1, "b", 1);  # we don't end up flushing any pages since offset is at new
                         # page, meanwhile server writes b to the beginning of file.
    close(fd2);
    close(fd1);
    file becomes: a x 4096 (no b)

With "netfs: Serialise unbuffered O_APPEND writes" [2], the original
Sashiko review in which it said:

> netfs_unbuffered_write_iter() only takes a shared inode->i_rwsem via
> netfs_start_io_direct() and sets the write offset from the local cached
> i_size in generic_write_checks().

is no longer an issue for a single client (i.e. one VM), and I feel that
making our fid O_APPEND while we potentially have other FDs that are using
the page cache introduces too many problems.

It is possible to "properly" keep server-side append semantics tho,
probably by flushing any new pages before sending our O_APPEND write, and
also making sure not to use an O_APPEND fid for writing back unrelated,
previously cached pages.

Hopefully this is useful information, it's of course up to Dominique and
co.

Best,
Tingmao


[1]: https://lore.kernel.org/all/20261213161520.1603884-3-pc@manguebit.org/
[2]: https://lore.kernel.org/all/20261213161520.1603884-4-pc@manguebit.org/
