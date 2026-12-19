Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699678;
	b=LchECOTc3A3MZtVnlgOfw24kQl1gx8V+SVp/lTI084UU6hphKGqzSvvlzUtUnXbr7ZTZ
	 c2nFJDqY0Zl3AJvhWwLOSn+GxPK6HS4BqZ707tqpe5Dw5DURl6nwdrVcNjs3M310ks2KN
	 P1MCSogiyUnYft8ovRRZYYTJQn7+yvcM1lG+Mui+j7r+eB2clpAzItcypNT0wuWOaWwGa
	 jEBR4r9bbj/tjerz71wGLvwPmyUHfORLeBROBbc7U/POUiUfk6kKvWB5PEDa9c9m74/Ar
	 Tz2hd22cBfEB40YvhfWGgPy39HY/Oi9aEXkCrpkvOB2y/206MU0glXIWv7hrVZmipDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xWGllRJUesKsdRqZq0krFbPHD0D7I634cn4h2U7K2go=;
	b=lD541sbPZkIOf8RNyozM0TvZpLroirDPii7pW+/w9OYtc2hWKudeQpy3sOkbEhPRYg/Y
	 79yiqItoqodDCjR4MKXMenGeTc+MCqVmNOnsgd6PZPbLkmitlhm7YJAfy8KVL0JpdZvcF
	 eBQZKrPjL4K7HlAdI3WtHyFmiI1h8LrDBuVPvCFD5ThrhKwKckBXfz20sGEtvTXmeXh/W
	 /6gC3NDiCPMu+HawnlSta4Zi24AcOzjf/PdQsdKxia+dExTKeS13tTxbAG5OvMSQapMlR
	 rcIGHUHX8Jlzy7Dn75HF4lurdof+XsQOo3epQlwBu2fq3f9eF4dJ0Lmbm3yA9XcejbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPTmiqwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549DA606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 17:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPTmiqwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E521F000D9;
	Sat, 19 Dec 2026 17:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699677;
	bh=xWGllRJUesKsdRqZq0krFbPHD0D7I634cn4h2U7K2go=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nPTmiqwbd/75vmcf8IXclgo9v07yup95L7v4RD6Dww7O9Ep+exT4DKZSqV7NTvm1s
	 r2t8bDhRciveoDFgQyN767tdyIJPOd0kp3LKA0I01t/Me6TdprU+19fMolBb5VmrAw
	 jeX4hiuMIroukUP8y+VHD+dain8y1Gf8RB8emZcdbKy2B/iZlUxkOH9+jFl8LcgBpM
	 C+219mSj0RW3ek3BP119VAVrw7dVHstwHbGCjaAxlAUyR56DsKLSGvbumVw3pgKvm+
	 XXLFO9zmzmzENkLh8N+bToCRtPfk8664kB5wYugh77wFtuTSrsoXsQRX/C91CVH8Yw
	 cRCBGs/R8Hr2g==
Message-ID: <sashiko-outbox-279697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] 9p/rdma: return -ERESTARTSYS when semaphore wait is
 interrupted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <f28e6e6682a56f0b346503db1e5e22effece7df2.1797697004.git.zong.carry@gmail.com>
References: <cover.1797697004.git.zong.carry@gmail.com>
 <f28e6e6682a56f0b346503db1e5e22effece7df2.1797697004.git.zong.carry@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/9p: tag reuse and cross-user reply leak on interrupted
  TFLUSH
- [High] 9p/rdma: non-fatal signal in rdma_request() leaks p9_fid
  objects
- [Medium] 9p/rdma: -ERESTARTSYS in rdma_request() leaks errno 512 via
  wb_err
- [Medium] 9p/rdma: rdma_request() leaks -ERESTARTSYS into wb_err and
  s_wb_err
--

commit ee21adfb8eec8a736e08f896588161046ccec954
Author: Zong Cao <zong.carry@gmail.com>

9p/rdma: return -ERESTARTSYS when semaphore wait is interrupted

This patch changes rdma_request() to return -ERESTARTSYS instead of -EINTR
when down_interruptible() on rq_sem or sq_sem is interrupted, and updates
the recv_error guard to match so that p9_client_rpc() does not mark the
client Disconnected.

> diff --git a/net/9p/trans_rdma.c b/net/9p/trans_rdma.c
> index c60a2bb1d3a3f..e28e6a531516a 100644
> --- a/net/9p/trans_rdma.c
> +++ b/net/9p/trans_rdma.c
> @@ -365,7 +365,7 @@ static int rdma_request(struct p9_client *client, str=
uct p9_req_t *req)
>  	 * overflowing the RQ.
>  	 */
>  	if (down_interruptible(&rdma->rq_sem)) {
> -		err =3D -EINTR;
> +		err =3D -ERESTARTSYS;
>  		goto recv_error;
>  	}
> =20
> @@ -408,7 +408,7 @@ static int rdma_request(struct p9_client *client, str=
uct p9_req_t *req)
>  	wr.num_sge =3D 1;
> =20
>  	if (down_interruptible(&rdma->sq_sem)) {
> -		err =3D -ERESTARTSYS;
> +		err =3D -ERESTARTSYS;
>  		goto dma_unmap;
>  	}

[Severity: High]
Can returning -ERESTARTSYS here allow an interrupted P9_TFLUSH to free an
in-flight tag while the mount stays connected?

When a task waiting in io_wait_event_killable() in p9_client_rpc() receives
a fatal signal, it clears TIF_SIGPENDING and calls p9_client_flush(), which
sends P9_TFLUSH via rdma_request().  If rq_sem or sq_sem is saturated and a
concurrent wakeup (such as zap_other_threads() or cgroup.freeze) interrupts
down_interruptible(), rdma_request() now returns -ERESTARTSYS instead of
-EINTR.

Previously -EINTR caused p9_client_rpc() to set c->status =3D Disconnected,
preventing further requests.  With -ERESTARTSYS, c->status stays Connected,
p9_client_rpc() ignores p9_client_flush()'s error, and p9_req_put() frees
the unflushed tag back to c->reqs:

net/9p/client.c:p9_client_rpc() {
	...
	if (c->trans_mod->cancel(c, req))
		p9_client_flush(c, req);
	...
reterr:
	p9_req_put(c, req);

When another user's request reuses that tag on a shared mount, recv_done()
delivers the delayed server reply for the original request to the new
caller, causing protocol desynchronization and leaking the first user's
reply data.

[Severity: High]
Does returning -ERESTARTSYS from down_interruptible() allow non-fatal
signals to leak struct p9_fid objects in p9_client_clunk()?

When close() drops the last reference to an open fid via v9fs_dir_release()
-> p9_fid_put() -> p9_client_clunk(), p9_client_clunk() retries once on
-ERESTARTSYS and skips p9_fid_destroy(fid) if the second attempt also fails
with -ERESTARTSYS:

net/9p/client.c:p9_client_clunk() {
	...
	if (err =3D=3D -ERESTARTSYS) {
		if (retries++ =3D=3D 0)
			goto again;
	} else {
		p9_fid_destroy(fid);
	}

Previously -EINTR always entered the else branch and freed the fid, while
killable waits elsewhere only return -ERESTARTSYS on fatal signals.  Under
rq_sem or sq_sem saturation, an unprivileged user can now interrupt both
clunk attempts with non-fatal signals (such as SIGUSR1) while the process
stays alive and the mount stays connected, leaking struct p9_fid, its
clnt->fids entry, and the server-side fid until unmount.

[Severity: Medium]
Will returning -ERESTARTSYS on a non-fatal signal leak raw errno 512 to
userspace through mapping->wb_err and sb->s_wb_err?

During synchronous writeback on a cached mount (for example fsync() ->
netfs_writepages() -> v9fs_issue_write() -> p9_client_write()), a non-fatal
signal interrupting down_interruptible() now returns -ERESTARTSYS while
leaving the mount connected.  v9fs_issue_write() passes that error directly
to netfs_write_subrequest_terminated(), and netfs_collect_write_results()
records it via mapping_set_error() into mapping->wb_err and sb->s_wb_err.

A subsequent unsignalled process calling fsync() on that file or syncfs()
on any file on the mount then receives -ERESTARTSYS (-512) directly from
the syscall, because no signal is pending to trigger a restart or
conversion to -EINTR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797697004.gi=
t.zong.carry@gmail.com?part=3D2
