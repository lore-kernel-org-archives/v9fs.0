Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889822;
	b=R8BcoWQpz6v2MWtDUs5Kec2ffiZZ088r4VNAHQ8oBtahOBxDKuDutQGVi8Zm0/bMqy6Q
	 n6WxI6TGVKODzXPC/wNHq5dJs7ReM29ovBPFvno/e9UPKS8ZeU5TP3K56EfpjKJrIoQLA
	 8cVchHHyUFmOgMfKX1hL+FneX2tM7rAzGwBR0qzXX8HkK0ih6g+2CUdi4xvBRYN74Dktb
	 bU6lnUP5HmD6pqpTgddTHOXU8ShsFC2/CB6CZ94EFMjCSzXPqBB92IGEXjM00aRIvGTVT
	 OIxiihsbSE3HrCGCcBzZszesv4MRM5IbUQNshANzhWVejn2IA1YpHtPj69lX2tkeHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889822;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=tMmOb+kfrvX/DSFWuoGlsvJr42A5ORbZ0X0FlgLSBpY=;
	b=gyM8NwxuXCHDdfD8acAg3x5kJmVsjipA/fnMOsIoTi/fpPRXIJeVHY7dz50fiQUR+j0w
	 hNc8GHGtX16rWrz1MauzZqMMO+OI/9o9UFVpaX2TcfNe/MJxA+fiVxlE9+3NoY3lFYFmK
	 5wBGjDFTMKO37YfEbpOxx6iYHrmVj/QgAI8gVRtbuGSguhBKtVfm1L0LtI3YnwIslNOO1
	 NKqPqE0TK76YcnEba3XlybCLZHOapUHui/gM3lKmRkVRR/33eSnHq4isNu4Ml+BaLrAZg
	 g6DbvlJZuvjg1xyzZab2U2GWOzLv3JVrGHXVciPT1En5sb79fC639DHrnREbjivb8Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="lJ/u9oLB";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56B9606A31F;
	Sat,  2 Jan 2027 11:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=lJ/u9oLB
Received: from [192.168.2.221] (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1DD6E4C0E00F26;
	Sat, 02 Jan 2027 12:36:56 +0100 (CET)
Message-ID: <207faac7-9100-4f97-bb83-ec44d4ae9473@molgen.mpg.de>
Date: Sat, 2 Jan 2027 12:36:54 +0100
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
Subject: Re: [PATCH v2] 9p/trans_virtio: Abort suspend for mounted channels,
 restore idle ones
To: sashiko-reviews@lists.linux.dev
Cc: v9fs@lists.linux.dev, Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
References: <20270102110722.169751-2-pmenzel@molgen.mpg.de>
 <sashiko-outbox-295346@kernel.org>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <sashiko-outbox-295346@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798889816; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=tMmOb+kfrvX/DSFWuoGlsvJr42A5ORbZ0X0FlgLSBpY=; 
	b=lJ/u9oLBlvFjpxAyb3m9Nf8Y8HFzbalglBJ6V2lbDBCYteZ7dEn2j0DlU3W6VfRurh2nkeMCBIEc
	GDrmUtUyTdM0KpgCQcXcv7xtwKjTcbzzUQZ8Eu5R097km0rs7p6rs4oT/crSYgT+Pd0YGUpvP4Tp5t
	UpB6PUDdsBnWIGX61C5jCRzXG+mQx0+oPPt31Ino5Txlso214aZHN/B7HNka57qiS/X3sQ0k5B/ZKy
	Qi9ZOG+1U/rcN/b3/0PLhg1mGiUeu7gqNr8lGzxe0YT0U35AFybWDkg0TKn7MvX0YJYa3MEr1rpnlj
	hwS0kUT3oNmaI8w4X4bzdVUteNRsSjTA==

[Cc: +Lianjie]

Dear LLM agent,


Thank you for reviewing the patch.

Am 02.01.27 um 12:19 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] 9p: leak of DMA mappings and indirect descriptors in
>    p9_virtio_freeze()
> --
> 
> commit c0fcef641c79121fd294ed75522b0449d10bf053
> Author: Paul Menzel <pmenzel@molgen.mpg.de>
> 
> 9p/trans_virtio: Abort suspend for mounted channels, restore idle ones
> 
> This commit adds .freeze and .restore callbacks to the virtio 9p transport
> driver so suspending or hibernating returns -EBUSY for mounted channels and
> resets and recreates the virtqueue for idle channels.
> 
>> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
>> index 9fa63e3ebf673..f8bc0279030b9 100644
>> --- a/net/9p/trans_virtio.c
>> +++ b/net/9p/trans_virtio.c
> 
> [ ... ]
> 
>> @@ -776,6 +782,75 @@ static void p9_virtio_remove(struct virtio_device *vdev)
> 
> [ ... ]
> 
>> +static int p9_virtio_freeze(struct virtio_device *vdev)
>> +{
>> +	struct virtio_chan *chan = vdev->priv;
>> +
>> +	mutex_lock(&virtio_9p_lock);
>> +	if (chan->inuse) {
>> +		mutex_unlock(&virtio_9p_lock);
>> +		dev_err(&vdev->dev,
>> +			"mount tag %s in use, the device reset would lose the 9p session; unmount it to suspend or hibernate\n",
>> +			chan->tag);
>> +		return -EBUSY;
>> +	}
>> +
>> +	virtio_reset_device(vdev);
>> +	/* There is no virtqueue, if the previous restore failed. */
>> +	if (chan->vq)
>> +		vdev->config->del_vqs(vdev);
>> +	/* No new mounts on this channel until p9_virtio_restore(). */
>> +	chan->vq = NULL;
>> +	mutex_unlock(&virtio_9p_lock);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can this leak indirect descriptor tables and DMA mappings if unreturned
> requests are still queued on chan->vq?

In principle yes, but I would rather not change that in this patch.

I could not reach this state by killing tasks. With a test-only change 
that stops kicking the test channel, so the server never answers, a 
killed stat(1) and a killed umount(8) both stay in p9_client_flush(), 
also after a second SIGKILL. The channel stays mounted, and the suspend 
fails with -EBUSY as the tasks refuse to freeze (6/6 runs). So .freeze 
is not reached.

> Draining the queue with while (virtqueue_detach_unused_buf(chan->vq)); after
> virtio_reset_device() and before del_vqs() (without dereferencing the
> already-freed request pointers) would release the indirect tables and unmap
> the DMA buffers.

That would trade the leak for memory corruption. If the buffers are 
bounced through swiotlb, unmapping a reply buffer copies the data back, 
and by then the request and its buffers are already freed. I tested this 
with an artificially queued buffer, whose memory is then reused, with 
swiotlb=force and iommu_platform=on: draining overwrites the new 
contents in 3/3 runs, and not draining leaves them intact in 3/3 runs.

The actual problem is that the 9p client frees a request which the 
device still holds. p9_virtio_remove() has the same omission, and 
Lianjie Wang’s series works on the lifetime of the requests [1]. 
Draining the queue is only safe on top of something like that.


Kind regards,

Paul


[1]: 
https://lore.kernel.org/all/20261109105251.2545764-4-lian@is.s.u-tokyo.ac.jp/
