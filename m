Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951050;
	b=RCL2QYOguzjQe98pi+WZyuk7yagPZBSHQGnUKiIy7FWZri+acXj6MJDvFNeT3/9y70Wb
	 2ZFpWhCwHJSkwDOWadd5XFNclHQU9UxwjHlLtluRZvTo7sBD7ZKyVcMBtVIx7e8QUkhSD
	 vZif2BI29uNhvDNA/rO3foeN4YaNzaos5tJlxnuHa5KKjwcXbKbQTrXZctx6QMugoru4K
	 /mAWVeoIGZeQYJXO+mTGSWHjyJ2iVypYhEWbP/70IEoGxJEMcxJBo69XP7D4Ll56YcIAK
	 OCOqJYG4YPqBVHJvoofwFAtaIpKh7pZCHgkWr3njzi1MlZIpLytEMh3QPe5xckx0A7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4VgMZgvRW7knSS21FiWx7K50men05EyRq2AHK7SQIZ4=;
	b=ENNG8AejpikCstr/TU25cVHwQdMGcjzAxEJjl/M1miGlUxlm08YAI0nGVyE+1MJyGl0N
	 Sp4j8QIYrS9hvxc15uD3IHT9+7NUGsKIllmNrjUaEsFKDwdMZ+RyhpUQu6HbCYH59qvJK
	 OWouqABqu5V/ViAmFvN9y9NY57PIn7UhUdekUgWI4bG0lYJhK14v6vfG1vU5OYtSqPYGk
	 1P27QOwAqJgYmambXwsp+nrAwHAPpUPSfzMNWQ2Cspc8wX8uNmplTT5iH4idfyOwGhFmK
	 NR7RBWBFSOtOK5Z/yDwNByqfmlL/woEDTwelQn4jfthLfm2LuiEU9ghUNDDoidryKvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FO3gWnIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370AA606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 01:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FO3gWnIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1A11F0092B;
	Fri, 11 Dec 2026 01:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951049;
	bh=4VgMZgvRW7knSS21FiWx7K50men05EyRq2AHK7SQIZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FO3gWnIWDK699Y/F/btQFanL1amlF+QS3H1bZV/5TTNjuMdIlSrvlMFPvSvGpEZzn
	 l5LEIc/Jsu24aP7LxaDsTU/JtOmJqB4O1vc45LF4QMmgO+qaoFs95RdMRihMKezkZx
	 MMmTIo2Q+37gsa8G2rf+h7nS7P3a8bqi5MfuIDzSoysbzx1S2vahvSRchEkdTkUAfH
	 hkPCd9WRUJLnM6YEkPXxLJzlOGkbaK2CBSjRivwl5PPScynIu3Bp6AULEbut15AF7T
	 xYhekJN/JNShEwRIYDSgSWZVPrvn/qNkgNEqlYQiS6Ner6cSXyDVAIvOxJX8YGmb66
	 rq2/It8Z+3yRw==
Message-ID: <sashiko-outbox-262275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: give new attribute extents the flags of their
 attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
References: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 01:04:09 +0000

> From: Ernest Borowski <ernest.borowski.git@proton.me>
>=20
> When the mapping pairs of a non-resident attribute no longer fit
> in the records it already has, __ntfs_attr_update_mapping_pairs() moves
> the rest into new extent records, creating each with flags 0.
> For a sparse, compressed or encrypted attribute the new extents
> therefore look like extents of a normal attribute. ntfs-3g and ntfs3
> both copy the attribute's flags into a new extent.
>=20
> ntfs3 validates each extent by its own flags. Since commit 20fd9f64c005
> ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()") it refuses
> an extent of a normal attribute whose last vcn lies past the end
> of the volume. When the mapping pairs of a sparse file written by this
> driver fill more than one MFT record and its last extent ends past
> the end of the volume, ntfs3 therefore marks the file bad:
> [ ... ]
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org # 7.3.x: 8deea344965f: ntfs: only require comp=
ressed size on first extent
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-ex=
tent-flags-v1-1-0d6ae579fe23@proton.me?part=3D1
