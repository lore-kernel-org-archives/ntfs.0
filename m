Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297648;
	b=v03NDQJNdT7iDCifyN37OXQToJ0GOOMBGrhhbnwKrG9+IFSJVDx+1+gOR1+Rf8qnUo/Z
	 PNkR0JC19OVAeKJJm8lMhBlv4xA/tkfZzlmFYeq+Lok+SPbFNoBNbtWs9/FdaSv23lhFQ
	 3Wc/FTRzTHMPVzaqeTpAQzSf8xtW4ECmaxDkbD8w3Ah/b5MglmacpTpaxZL3TQXpJoL0h
	 6U4Tb/bZy19mYigpJWyJTkOdu41iC/J5XBO/l0ptYtnSoIfAAPQ5VkQWGMdJjP0+RvK0G
	 OCYHoGRcu75Uhhxt3siDPZlsZDopxMV1M83qBsFAcLQufpI2yq62k2kX+cQYb0ipErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297648;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SOdnDcjD7VV+txZI7mmqRyT30KClNpaVkesJApcq1Hs=;
	b=4VZiAu9mi2nJoiqFsRkw4Hby340DXRA59mylpYF6N64N7FLw0PxS+t53vbrjQz9RWWO+
	 /m7a6b+XR/qXk5RI5TQnLpa/rEbi3WQUKkmRXvJ0ONomcidvIgaRMIn1aI4XOhujFZefU
	 VQoRCeGSTTRkkKiBJerYSJ1yjuJqmbqyyQVFbqVVo6EJtFPtg0Uv0opNfUbXXjv171sYk
	 Axsz9ZDIxMCrRSwEg4IsooFX6i4OJSei1tpEahySo5RkIkS6TtaJVN/UY27pEbbVGik/0
	 R5MrNFR5poFIxwgwVdpVZrJeqomWiMHqJvYB4D2Hy/BQbLlN81JbVIJ+XiXjokFBrNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="V+Wp/5BN";
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64BA606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=V+Wp/5BN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797297646; x=1797556846;
	bh=SOdnDcjD7VV+txZI7mmqRyT30KClNpaVkesJApcq1Hs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=V+Wp/5BNiFMEDzLqwWCnXLg/FQF1y6e+wqQJgLv7CpySDhHnF3WhhYCe9y3NE8J0g
	 5eN9hZQH0loTxNaWz5ASKYuiOjIvraYPG4Dq6wAz9vOfoaSTVoektxUJoZrcjRxfBO
	 9MxwQhuGJFi0WAqmzwI1jss90Rx9VbV5zcZvn2Xh4Eq9Oyfv4HeoWi/TmokV+XXoXv
	 vwQtE7fgsh4G7VjIQFcm7k3JCjaFFWOMzZCVWG4XQx9pcLUZfD74nRVQsMxaibxCed
	 XeV69tQFgu9eNQfVUIo9oS+csNP0WUTopyrQ/NvUbQxvrA+1ZZW/NKCbUi4ZoN3XsM
	 rHoqAndpEUtLw==
Date: Tue, 15 Dec 2026 01:20:35 +0000
To: baolin.liu@linux.dev
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v2 0/9] ntfs: add large folio support for ordinary files
Message-ID: <179729762640.1327242.1379901258067870064.b4-reply@b4>
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 0e316ebd34c70855a07479a5d69399119ad2cda7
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

Hi Baolin,

Thanks for basing v2 on ntfs-next and for dropping the patches that
duplicate mine. v2 conflicts with my two series in two places:

- Your patch 7 and patch 3 of compress v4 both change
  ntfs_read_compressed_block(), in two hunks.
- Your patch 5 conflicts with patch 18 of delalloc v10 in the cluster
  accounting in attrib.c, lcnalloc.c, mft.c, super.c and volume.h, and
  with patch 5 of delalloc v10 in lcnalloc.c.

Both are on the list now:

https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151=
@proton.me/
https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea=
7b8@proton.me/

Whichever lands second has to be rebased; I am happy to do it for mine.

Thanks,
Ernest

