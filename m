Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932629;
	b=Djg0uucOnmfVhc37+9pwmrYCuI5TYsox9iEfATiVUn0aWVcuh7By4JeJ67PhOvbL81Mp
	 X7Z4X/kdt2x8KqrKadJAIIdyM5mKg5oKpN9nwDTQt4ZCvM6GlK8UE+PPSmIRlenwIPX/Q
	 DhIT7pEI0H4wj11RRvqkgH1RUaqC2JS+PglXaWQcUpbsGVwqLJ3fAn5/+MxkQRlpOCfHe
	 roa1ZH6CuyC7BuPdktmtnArdLwfiXFKkAX3KVzJASyhddNNas/ZVz+OAYxeW1kyTfbo7+
	 hhyvroPe6/LjksvPSyl7km2JqbQQi9K0K6I7Cl5eP3NtwIWf8Je6eDsIq59Gx7/MlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932629;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zn6NLa4cuOzAJHJcGtNQRKHooNsJvS8m6vykqGoQNtc=;
	b=WX/ceUdMPrGBsnOtiuPqfdB/5MjBf4EMIRyqDDMKpHfZkS+HGKNmId6nTbBxVP6tjDFB
	 m6tdq4IW6MWFND2WQDuJt6W9jun9vf8kNOxpndqjhld5MELMF/WCDokdQBaaw50ghVXUp
	 zzs2wuHs9AzdCSJBaDE+hThECzpKxnq2moNhvPl7tbOQW8oFGl0XXreCFOPpVdxl7bzIc
	 P0Uv1hpq3SMyhNPkDUpelrwjhDSh7NXWKjRPalBAmgvqMrjMSdlP0wERcQoJ49+QRoYNj
	 fMwgJ35v1heiLddOymK7ejx84TjbFhOHSX4CLmpuuW7UEqDlGTbPFyRsPqDwIYRsMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J3BfJ7Co;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CE7606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 09:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CE7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J3BfJ7Co
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797932626; x=1798191826;
	bh=Zn6NLa4cuOzAJHJcGtNQRKHooNsJvS8m6vykqGoQNtc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=J3BfJ7CoNH33f53hlhgbcTqrSR27CGjRiyi6AfS23ul4L/Nq55NGcntcHHalnHd2U
	 QMpCVR4yOyoN/NSTDwlpv7Vdi3k9YhL/hXD9HTaTJ82eUqTLbinsqRMBpLj2DaxEuO
	 a7/mr4p+2vRC+f2JjS1w9va9BRl79YbSbuNMFgHvSot/GxQ6nMj3jARPtlbTKJWpkh
	 iGx58kA/Nnki2KK0pIiUDc4O2lzY/6/FRlbYLtqF/0MfIMB2zwxhWGwKl0RY42ydjK
	 AS0tIyBV8houd47JF1X74Qy19dnf/ok6Q21RcENZl+5UcwWjTX+tV4iP6qMjcHpt6E
	 7SNfmvyrKzZ5w==
Date: Tue, 22 Dec 2026 09:43:42 +0000
To: Rich V <rich.varone271@gmail.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: map all extents if the first one has a single cluster
Message-ID: <179793261500.3937481.3699534687752782887.b4-reply@b4>
In-Reply-To: <CAHmmf9ggGkk0ScZPxWq2NdxgLYCqASFODpubx9DadSHcR=uMug@mail.gmail.com>
References: <20261220051805.3370732-1-rich.varone271@gmail.com> <CAHmmf9ggGkk0ScZPxWq2NdxgLYCqASFODpubx9DadSHcR=uMug@mail.gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 52426a3e2dac95fb4f8e747966b00214c2d77fbb
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:26:08PM -0500, Rich V wrote:
> I have a v2 ready that also covers the check in ntfs_read_inode_mount()
> that sashiko-bot mentioned. Would you prefer that I send it as a
> separate patch, or do you want to take the fix into your series?

Please send it as a separate patch. Yours was first, I missed it, and
a small fix for lost data is easier to backport on its own. I will drop
patch 10 from v7 of my series.

I ran your script: 14 of 140 files lose data on ntfs-next, and none
do with your v1 on top of my series.

My patch also has two checks that v1 does not have. You may want them
in v2:

- ntfs_attr_map_whole_runlist() skips its last check when highest_vcn
  is zero. If the second extent is missing, the runlist is still marked
  as fully mapped. Dropping "highest_vcn &&" there is enough.

- ntfs_mapping_pairs_decompress() accepts any length when highest_vcn
  is zero. I reject it in an extent with a lowest_vcn, and in a first
  extent of more than one cluster that does not cover the allocated
  size.

tests/ntfs_damaged_mft_runlist.sh in linux-ntfs [1] tests the $MFT case.
It fails with v1 and should pass with your v2.

[1] https://github.com/xerrni/linux-ntfs

Thanks,
Ernest

