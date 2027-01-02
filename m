Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870607;
	b=glgl7zlgcYI4LE58+uZ/oMQI9ro1bycqZavQMZxe4Gn2/I+FPRQqcu00RcY/R6KurvAD
	 /yc6Uu39cz2LnvO5ZeQ/rcmu7sz4AWbKWE4V2gVSuohbhHKs4medjGGQJ/3/EaeFpDfb+
	 Zv4W5c4kCpp/jq6TLTrKvDxwDoxqC0eDTyI93Ni8kPrg/mzV9MQPfeXey+A8SCLOKmxdE
	 38Rs8yuQvaiWDZTun2mL1De02TrrD9UGDqlD41ANELFfMyudl3SjKnfK5nGArruREzezQ
	 /dBy9YrUz609+oRUmAAOx8uCrrn/hEZIqhOgXhcfmjEf+ZqtXIOsHGFO7GLFuLe+HXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vlxkkyYSVmG38Yd5A0uAgb/ebOAYuc1xRpxMt77Jq14=;
	b=OxaauC8r3hR9v8c0s2b8pYtuDr/d4lruP3m0oO7TXxzYlpMM+K0pRBHLurURLWKvutHe
	 fQnf3N6zEeQmr0mpmTuMJIdYFY8YkjwrMvcPdhWkLRAlgtZ5/LuF7sUgoDN1a8858D4gk
	 VXzGdDm9pR21wrxjPwHd34o5yd6aPkezxqofiB4xT9vDGmjwNw9hgQJC5KGsZlvMPKrJi
	 DKlTspvKCMtij9RVxKm2T/Htfvv5ktyJWq/qW6DyViVM6EF5LXQSPNAqFm27fkQ7/QuVy
	 /8hALmriaZuHZiEdYLfAJOpCtOJXynoyKNKfTJ7xTeaiRY5BKqRrqd1sCPLD+whKb/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efcfSPlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAE6606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 06:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efcfSPlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B1E1F000C4;
	Sat,  2 Jan 2027 06:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798870607;
	bh=vlxkkyYSVmG38Yd5A0uAgb/ebOAYuc1xRpxMt77Jq14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efcfSPlSrGTm1fl7b3YgVQlLPFlrpAFE27cLgJ0z/M5ZmKSsDTpTtKXHkymzS4taw
	 2eBvLErbMzMWSEUA9s0tqduQ4/m9XpiiM8zsAzUM+hIQ/l1VVNwn9IdR72ky/hhVUC
	 blg1+SnJlJ0bEDKPkwpEaBG1DihH1BIz3kEgzpkwcEAj6oikz+pkAN+NJkL8IpvUSu
	 RzGP+xQtL10mWf0uKZQOFO9J6+WEg09k8XNCfnXpRkHCBmiv47qdRiOadbwr1cutt5
	 67uhQAmd8DR2jy+BKnxvCOeP+Udq+xIqMEhnaSI9MRAHjsVvE6GM5kLA9O1l4IeHsY
	 c7jDdxOTGOi7w==
Message-ID: <sashiko-outbox-295205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: mark MFT record dirty after root index truncation
Reply-To: sashiko-reviews@lists.linux.dev
To: ogunm61@gmail.com
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102060646.8626-1-ogunm61@gmail.com>
References: <20270102060646.8626-1-ogunm61@gmail.com>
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
Date: Sat, 02 Jan 2027 06:16:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: missing Fixes trailer for ntfs_index_rm_node() bug fix
--

commit 3d585656d4672338807c343235f47526a00bd290
Author: Og=C3=BCn Mert <ogunm61@gmail.com>

> ntfs: mark MFT record dirty after root index truncation
>
> When ntfs_index_rm_node() replaces an entry in the resident
> $INDEX_ROOT and the size does not change, the truncate path can
> return without marking the MFT record dirty, so the replacement
> may never reach disk. This leaves a stale entry in the root.
>
> Mark the record dirty after a successful truncation.
>
> Signed-off-by: Og=C3=BCn Mert <ogunm61@gmail.com>

[Severity: Low]
This fixes a bug in ntfs_index_rm_node().  To help stable and downstream
trees track the regression, should this include:

  Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102060646.8626=
-1-ogunm61@gmail.com?part=3D1
