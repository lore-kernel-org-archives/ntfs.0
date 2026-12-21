Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838512;
	b=wiAYpni8t6zaBQoZ89dXZRgLUwNpK8ONyQjEgo2GMY+zJTBEO9xAhRpnxuEMxULXYocR
	 5tawYWcnlGKLC7MTRAnulkhReHoJiYSVNPyvyG+o7uPuqLSDCjcU0puPBN0eQsFgCTeho
	 5csg0NXmIEToeDXfsE8vvj727YsoXGAhnlg27ZNrHBlmQonHtA99osZdXXpeeCKSZiOzi
	 VPExjlACnfGillKrZkh8g4skIu/lvUKj/WayN1MuYUsSSMFKivwaPF+4+n8hoHyTjLO+h
	 f7zcyXDUnqI7FleY4cgPZsK7JgYzztL2TLig+DYLKiAkhbABVLa6ndG1hfs8QgjjynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yG/bo+xdSUGAvJkKO4XcD+i9tMpm4PgHI4rVb1ICblI=;
	b=N2+ZoL/QrskEobxqbS6Y7bOSAUtTP4v9LNsHtn32Vh5Rwrw8OC7JAfO8piiUD1PfGzJf
	 SoiozEfxCHK1Jg5cSo6/MZrAbEuZOpNh1JjAffYH19k8tOCUIOjTB1+e6662yfOBU4rnp
	 HFhfBPQF6wQAtSzND41GuPVap/+/BtktQxIIMkH6FjBnKBJVPEFdGYeB2DIliFOJHj/qm
	 BRDPpDojoWripb8pOzaA/Ua9r2nwi0dUG90U/r0GjRsJETkzB3hmguxI3s1XK6tE8PU2b
	 9W7QOIugn9vNcIiFQiplbUxB4fIzvwyIAf7H1FZs19MiIhpcpZa98LkGZPPksmCRRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFuYxS8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E473B606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFuYxS8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546751F000D9;
	Mon, 21 Dec 2026 07:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838511;
	bh=yG/bo+xdSUGAvJkKO4XcD+i9tMpm4PgHI4rVb1ICblI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFuYxS8l2wbkk6XrLVvWnEOXm2Bcp4zJNTSDDOWSXjraUFtr+gPlkg0vk1sEVVFN+
	 pz3MrXRsVSCqkAvZy6b+j1PriY/1mJkcF5/P4JpRw4YuGwYP2TBfb2E/XiEYaRmym1
	 KkcFLJD4TRv0vD5gJprQXVxqqrqgauSXzdbJ91yoNdIDvm7hX3XnVA0IwQ5p/L0vZB
	 w0LNXChlVhJso4nFJQkvNx/XVWjJR99PjZY2hQETO728Dzwv/lFk66HJl6qhY0I0mE
	 Mmgt3UuSJXX5srTjIGp9p0u7bhsNsjIIzM5d/iwJn9OECjVQSO/CUhu+f3h6BpuLd6
	 8/cJHvMOp+H0g==
Message-ID: <sashiko-outbox-281111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/9] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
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
Date: Mon, 21 Dec 2026 07:35:10 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2-7 and 9: no issues found.
- Patch 1 ("ntfs: allocate and write a compression block run by run"): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: keep the old compression block until the new o..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-co=
mpress-fix-v5-0-517df975741c@proton.me
