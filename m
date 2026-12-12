Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041203;
	b=VvjjY82UqnH+Gm+anzV3DugNrC8x0TeCTm3+wNY8uMR2+s9owzswEBL3nHCK9eSGmzEa
	 1pGhkO4jlN8LxuFZPXYJEFkznTHGbKtxVU3lYkiMNZShVBaA2avH4RV6rquXQ1ADPxZ9I
	 tInf3SzR4k4E63ttj5d1r3T+rU0nhDZTdT9kPyYHmGLFNye1YCfyQTAH6X4EDCmSh3EQR
	 geRlUlfmFqPNwtU+It1L6OCsc6GHsu7GtkyMAQTI10vhTJyAoUrkV/PWOUqbHmnzhoF2i
	 eNQG51nMtWafIuy3gzUzy63qbLQqMmvskWhyvQK8lAUAd3QX23gVXiQ/oGV5o11nMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JWAhKrtjEk0uBsyHlGZWv1wuF4kp9qouavfhnFwvMd4=;
	b=OxwKE4t8XZqF4bxLJXIL8/uu5LABGqwrBfq7vsazamNzAsS3XcC+4gTT3dWMSZZm+nCR
	 k0rD1EexMbZBLoMkrk/6Ofc8EMKKKeQV/PqQe72xIQzh4mTbb4Day97jwCvrZ9VR/HBEl
	 KmnfzjZsulwFxQ4/nhesQ+nhXLG1Nxju1dznVUGLTdHRWRvEnqGX762Vk+lTITkV4URXi
	 I9bICmX6aHDsBrXSGzkl44BiNJC3hi5Wl/NCbJylVCOVLQin0dBPFq2HZkzriFEZQVoWX
	 ww2dYnWAjQGFTZ8CFC/KXQskJe+CMO8zSXpuVil616+oGqInbbPZLJWGD4r2rMb58iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5WKTYA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FE2606A31D
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 02:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5WKTYA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AAD81F01562;
	Sat, 12 Dec 2026 02:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041203;
	bh=JWAhKrtjEk0uBsyHlGZWv1wuF4kp9qouavfhnFwvMd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i5WKTYA2fdvycRbtb8vBqUxaOreibbo5NYZCDdogG3KM8KHYafh/V8RU23p6f05AT
	 FkKRNr5KG9NgnHxHCvXH3FhE6gZZSUSAihbh3S/zzsHL3UzCiLfqhDfGdYbRz1yHOK
	 HdnyuQIVhPw2vQ+8cfnRVuZ1O+znERh/lRju+XeVIW9gAV+sf1BShj7Hu/xyhUwDV/
	 tlNi3xLZrJBtd7Lij2KA8W0qT98CA2YNObSYkIP7+DZfPQJ7PIh3j4NBnUg3MsSR4E
	 zQvxm8wkp5CeGs4Rx1BIYI2Fv/GnvtoJUHaODVdWFpWoZfFAQwZa3bgqKYqj6R/kV8
	 B80l54SPFD+OQ==
Message-ID: <sashiko-outbox-264884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: unmap the temporary MFT record before retrying
 extent lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261212015255.44306-1-linkinjeon@kernel.org>
References: <20261212015255.44306-1-linkinjeon@kernel.org>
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
Date: Sat, 12 Dec 2026 02:06:42 +0000

> If another task attaches the extent first, map_extent_mft_record()
> discards the temporary inode without dropping its mapping reference,
> triggering WARN_ON() in ntfs_destroy_extent_inode().
>=20
> Unmap the record before freeing the inode and reset ni to NULL
> before retrying the lookup.
>=20
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212015255.4430=
6-1-linkinjeon@kernel.org?part=3D1
