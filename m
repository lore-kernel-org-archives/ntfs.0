Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312749;
	b=vb9+DLgTM2KnQYq2q8cop9i7FXk44bbe/3dH8piw6HMg8NhZvialFRdBzn4cB8WHAeJe
	 N8UomtyIUFHuelEQMQIsEY3kjSrFmUCvb8hjcIjHtLy2/MNxwPByENdas+hDbeMPTiQIF
	 tVYbglo7HZyJMHYqLegzNgjnfqsWDzJNNKv68PfinRuPAXA3d1kcHi+TIcvcAV+lJxlzl
	 kKps+4/IeFycax+jlhuBPFxnesh+mpoVHx0EHVCY6qiyLwU5D7KrydjHLv7YKvwBjGCH6
	 M7kKEUXaiiPmYvp4Gx+fjkcAbsnPt5q4FVOMkXvwrkWT0dyNaIcN5MrI4k0oL5xVilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=peU8+aljdUGAIqhNVgoANA6YVxEvh4igUY7CdeJgV7o=;
	b=bNZfluc9pX/HuCfzcu6n8uu6bEfw48fnoUVRpInkBXab2OZKgbYQc7cTSquwhtXOAeBO
	 m68oLQEPxkFOECtV80roXlWRntUw9Qcf5BWqUOa99dcuv8Ne8T4ay2iVZsR+Be1isFcxR
	 WtQhu79esh5UFCgDG2NVEVJvAjkMa9s3mSANPQRWAJQ/XuZDWGnFjAMEVxtaUl4tSs4yt
	 YSbnKZ5zwJbfVW+nzUVpLphQauE+i0GQMgRII6gq3FWsgEjBYUgOmnjphr1CQNf8fckQd
	 EkW7LVrpT2jQS+kAefzx6/05WpbAM/VynZD6tRRdhiYKYRnfb56IkyOulzrmkHqTPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVtUraNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402BD606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 05:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVtUraNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091171F00936;
	Tue, 15 Dec 2026 05:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312749;
	bh=peU8+aljdUGAIqhNVgoANA6YVxEvh4igUY7CdeJgV7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TVtUraNB6Wd4aPAa+oEH+BkqCyksvPgUNmGNgJB+zLS0FtbKDM7owEbUGMGlGGcBZ
	 Za0GtCC4dWJG5H2+7Cua6d/r5iXpwk8nGWuA4ucXZ1BDxVKjZ6VsQ5cucE4ofgqocd
	 LJis9aMMqhpxPeUewcKDQBxxpET1i9TQSaL0O/0UnW51sxfUU5UWj66zWdBfGxZiH6
	 Fg0lrq6z3zMye+WWtTuQ3MhS29lRahH/3hgL2LMMfHs9wfCwH3uWqrHiJ4DBdJHgqa
	 JjRRXwA+V4VFNZij49RUt9/OhnHmQdR0ONT76jEUNno+oIEbqJDMPxtgmwBwRC4exP
	 /oI3jYLhthDUQ==
Message-ID: <sashiko-outbox-270009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: preserve the runlist on insert range allocation
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215052156.581038-1-hyc.lee@gmail.com>
References: <20261215052156.581038-1-hyc.lee@gmail.com>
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
Date: Tue, 15 Dec 2026 05:32:28 +0000

> ntfs_rl_insert_range() splits a run or extends an adjacent run before
> allocating the replacement runlist. If allocation fails, the caller
> keeps the modified runlist, leaving a gap or overlap in the inode's
> VCN mappings.
>=20
> Record the merge lengths while sizing the replacement. Apply the split
> and merge adjustments only to the copied runs, then let the existing
> VCN update loop set the start of the trailing runs. This keeps the
> original runlist intact on error without changing the allocation size.
>=20
> Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator=
")
> Closes: https://sashiko.dev/#/bug/linux-7a64c565-8f09-42fb-94dc-65e2b64ff=
c2b
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215052156.5810=
38-1-hyc.lee@gmail.com?part=3D1
