Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820062;
	b=f0AQKxMDmbgcHYTo4tkx2kcAhBOLEYOD7iyqU6f6PUF5MAB3K1eAHmyqRvD8r8L94CWN
	 ajJkAV7JfWefsFWWd3nx8djYc6OamKpOge2XqhYwNFVwY1UZ9hp45k12gQ2A2fa5VMcYZ
	 XHFlgo8ck660nXOICeel1s8PvbsQR2VOj8QoTu9+eRHxMfo7vLPfr2dG1BqbeZehQPcyD
	 6pAmg68rGLLzvuAogKk5TwJ1HH1TlrwfPatQfl+3GVphOXSU18N1/2evRrJhvfO9YAMcp
	 Sz5wIXig/mTMKrHMrDEWSzDxysidPWZF2pekSsK2F0iq17OqCgI//sgP3rashDOP8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820062;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=wlIdL9qVAD6YxgM8SjMw3d8egAbs8SrDtUAsVs+0iWM=;
	b=op4DIe0xbpHnWPwo58t3AGb7kDeS7rL0bhRiQhajCQhJc8Gph2r8tNSi0oPlbuU+v62C
	 ixzLklBBeGlMaBb7JrUYGjujFz3zLbnWafMUvDHlq6+w1ceRSiG81UAdiwcQ3anl4imKD
	 ywAEUGuKp3wsajoqReByRn8/HD2JaAS23UF4qx1P6Wy3QiOtIO4r/HmJWblFWObFlvuPA
	 G9MT2jtWmhoTKxFyn4Fiqcef6FF4Xw5z8SbJyvzhNx8WTz2iAxgkl3X6nIWyjnxBvLJU6
	 skORGCJ894Q9UvFo5xv0IpwF+4SIe6VL5BiSRyoYFPA7q1r6HQLMEYWR3eI66UXpM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZVxeuf0f;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A156606A336
	for <v9fs@lists.linux.dev>; Wed,  9 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A156606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZVxeuf0f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796820062; x=1828356062;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=wlIdL9qVAD6YxgM8SjMw3d8egAbs8SrDtUAsVs+0iWM=;
  b=ZVxeuf0fsfPrEOx73hweujLBbj1nH1usmW9cU7qqCRdOXuwGGvJSYSjY
   3Krb62wR2UIZHGaIvKWEioZ5PR6g5eRyoaOIDtsMkAg2zSeDgdwWP2XTA
   dZOl/cFUe2DKl0iny4CXrDoCErCv1SigU3KG3KU0S14XhNvmI6Z2RNiKf
   LhO0OMyOgP9/D0CfznCAxG4mHjRbVS+V0+QrZn8uiJy9i3NpFlp1VAutu
   N3G7GplNNJ+pDpvqtBEuYciMwb5GeHRnhdOj/QiPbk23BFV3iAsNYyXQG
   sdvnMQ36I9iNtJsd4o9sw2TVfqzDWuBerh6N8S52vpFJ+LLTu6clEzi+x
   g==;
X-CSE-ConnectionGUID: dpWLshh/TCSUgOGIa18xFw==
X-CSE-MsgGUID: 6y97SYUWRhOvDQFMPFRRxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5712548"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5712548"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:41:01 -0800
X-CSE-ConnectionGUID: HJ0cWzaJQAi+08XEKvVruA==
X-CSE-MsgGUID: gxSQtPr/R6y1eW7rSDb2BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15050715"
Received: from aborzesz-mobl3.igk.intel.com ([10.237.140.18])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:40:59 -0800
Message-ID: <dcac520d941e3771427efa6c7e65c1d92d3d2b84.camel@linux.intel.com>
Subject: Re: [PATCH 0/3] net/9p: Add 9P transport over USB4STREAM
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
To: Dominique Martinet <asmadeus@codewreck.org>, Mika Westerberg
	 <mika.westerberg@linux.intel.com>
Cc: ericvh@kernel.org, lucho@ionkov.net, andreas.noever@gmail.com, 
	YehezkelShB@gmail.com, corbet@lwn.net, linux-usb@vger.kernel.org, 
	v9fs@lists.linux.dev, linux-doc@vger.kernel.org, linux_oss@crudebyte.com
Date: Wed, 09 Dec 2026 13:40:56 +0100
In-Reply-To: <avMeVSDYT9p9PHz4@codewreck.org>
References: <20260924162333.147033-1-alan.borzeszkowski@linux.intel.com>
	 <auKzZIyFW2CTci1b@codewreck.org>
	 <bc1ec916278d94116bd9b60e40b549612e3ff3a4.camel@linux.intel.com>
	 <20261109165236.GW176724@black.igk.intel.com>
	 <avMeVSDYT9p9PHz4@codewreck.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, 2026-11-10 at 22:38 +0900, Dominique Martinet wrote:
> Mika Westerberg wrote on Mon, Nov 09, 2026 at 05:52:36PM +0100:
> > > In case of one-shot backup, I think my drag&drop scenario from
> > > cover-
> > > letter fits it well. Assuming single thread copy, both transports
> > > achieve similar results, but with busy-poll enabled,
> > > trans=3Dthunderbolt
> > > cuts about 1/3rd of copy time:
> > > Copy from 9P client to a server, using trans=3Dfd, takes 22m29s
> > > while
> > > trans=3Dthunderbolt + busy-poll takes 14m50s (~1.5x faster).
> > > Reverse direction, same improvement: reducing copy time from
> > > 41m07s to
> > > 26m56s. All done on default msize.
> >=20
> > That sounds like a good reason to include it IMHO. Also I like the
> > simplicity - no need to run a separate descriptor feeding process
> > :)
>=20
> I'm sorry but I'm just not convinced it's useful enough to warrant
> the
> effort to review this from my point of view given my lack of time for
> linux work:
> - most of the speed benefit comes from busy-poll, can't this be made
> to
> work for all fd consumers somehow? (it could be an ioctl before
> passing
> the fd to the mount call, or it could reuse e.g. the existing NAPI
> config with network over usb4stream if that's more practical; in
> particular I recall some drivers supporting a hybrid mode that'd
> busy-poll for x ns/ms then fall back to waiting for the irq, that'd
> get
> you the best of both worlds as a sane default)

Point taken. I will work on another version that focuses on trans_fd
only.
