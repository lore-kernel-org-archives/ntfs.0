Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527377;
	b=gCs6akExm8zI1S4VFsTsPR85TGCLJBQLKJMdTOpYgkTc0iqXD9+MkwY/YFMJTuii/pih
	 B4SraO5EfSwaVb14TcbvNC8fTkORGDeHt6AD2qZjHrNR4NiFt/ML30MVV9XK9DA0dG96H
	 4Q3g6xTLK38w88niYY8noCQ9yK49i92aWqyKh6GgDxQJUqRrArZJh9IY/adaXjz4Wbi6f
	 Ajec7ckvfnxDFpeJLKEUQtTI8UAEwlAgTi30EnW9Gcg8+gXlA2m/N3RyR+PYZ+1JcmA3p
	 UAydJ1YEzagL04P65ZI3wpdcy0/lG/hw1nhPFVeb9GS2PGX7ebk0y1UuhCL5PcUtruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hj2JoD1NRchPeJ0riMoNAPEHrUPI1EaxQ9vFCx7SL0M=;
	b=3exoO82f7bU4O7EjeSQDktvaZ/mINFcQZf8ndLifgsWP+QS5yo/dY9KqBA29MWI2rXgN
	 FU9qil2uabTDt5GoKK0k+jqrLdlxPj/1bLnO/BwPBpEBUvfW4zN01evBKQX7lRJZUlB36
	 qdBaNo4uOrAceF5dC51UgQ+5tCUaJ9hhna7eSJbX9pqTOrV2IlaUR8sZbRXUNzAwLQvHu
	 9IP/1HRKNpIhf0bKIkM9Hmt1CRTVwfRhqqPH1VlHWSQhAsLWy6SLk6a8Y4EtizOVgHrxG
	 6FgkDlNHkEnwDFnw9qCR/LPiE6JjHM3LQNw7CvjYN5Ip7Wm0OYDfEEtFpjib2+VpGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zx9IcrXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5394606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zx9IcrXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0EE1F000D9;
	Tue, 29 Dec 2026 06:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527377;
	bh=hj2JoD1NRchPeJ0riMoNAPEHrUPI1EaxQ9vFCx7SL0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zx9IcrXcfp6gCqR8rW+C1OL8fKeCnVJIFstKtCkydfX/MbgspcflXkghyRdku5OtU
	 d+kAKfbyJ9EqX99HuGIlWvGlV+NgSFy6V0Hj45/KCDUzYXvbTdO0foyJ1BAtlUoRs6
	 1ibJ+bWF3/H3aMm1rtodGu0S7brDsQnv41LaKadWGZ6wewjDAHleSQRtDtKHbDc1M1
	 8H0HaLk7QKjoXnuUodB3DuKxHPzvmMZ/HUPS91g4e5cIb6nw1IbHShdP+B/lIHhSkq
	 ab7RJquvOIquFi9SPZokIzvCuQfdacRYPRxt/SpLXp9dkt2ps8TDsFhfT7Jcl8Dwi8
	 9GjKgA1QDVbmg==
Message-ID: <sashiko-outbox-291220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: don't reuse an attribute instance number that is
 still in use
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229064602.2823059-2-wahidzk0091@gmail.com>
References: <20261229064602.2823059-2-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 06:56:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_new_instance() wraps next_attr_instance below
  live instances
- [Medium] ntfs: unvalidated a->length in ntfs_attr_new_instance()
  allows OOB/hang
--

commit 1bccea3c67c4f198c8b6f00b006d824e6d7a383a
Author: Wahid Khan <wahidzk0091@gmail.com>

ntfs: don't reuse an attribute instance number that is still in use

This commit adds ntfs_attr_new_instance() to skip attribute instance numbers
that are already in use in an mft record when next_attr_instance wraps
around, and updates the attribute addition and move paths in fs/ntfs/attrib=
.c
to use it.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc786..5de746859f1f6 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1651,6 +1651,31 @@ int ntfs_attr_lookup(const __le32 type, const __le=
16 *name,
>  			val, val_len, ctx);
>  }
> =20
> +/*
> + * Instance numbers are 16 bits and wrap, so skip those which another at=
tribute
> + * in this mft record still uses. @new is the attribute being given a nu=
mber.
> + */
> +static __le16 ntfs_attr_new_instance(struct mft_record *m,
> +				     const struct attr_record *new)
> +{
> +	u16 instance =3D le16_to_cpu(m->next_attr_instance);
> +	u8 *end =3D (u8 *)m + le32_to_cpu(m->bytes_in_use);
> +	struct attr_record *a;
> +
> +again:
> +	for (a =3D (void *)m + le16_to_cpu(m->attrs_offset);
> +	     (u8 *)a + offsetofend(struct attr_record, instance) <=3D end &&
> +	     a->type !=3D AT_END && a->length;
> +	     a =3D (void *)a + le32_to_cpu(a->length)) {
> +		if (a !=3D new && le16_to_cpu(a->instance) =3D=3D instance) {
> +			instance++;
> +			goto again;
> +		}
> +	}

[Severity: Medium]
Can an unvalidated a->length in a corrupted mft record cause an infinite
loop or out-of-bounds read here?

ntfs_mft_record_check() only validates header fields, and ntfs_attr_find()
stops at the insertion point, leaving attributes after new unchecked.  On
32-bit kernels, a corrupt a->length can wrap pointer a backwards (looping
forever under ni->mrec_lock) or below m for an out-of-bounds read.

On all architectures, a small corrupt a->length can step into payload bytes
and stop the scan early.  Checking that le32_to_cpu(a->length) is between
offsetofend(struct attr_record, instance) and (size_t)(end - (u8 *)a)
before advancing avoids both.

> +	m->next_attr_instance =3D cpu_to_le16(instance + 1);
> +	return cpu_to_le16(instance);
> +}

[Severity: Medium]
Does wrapping m->next_attr_instance below live attribute instances break
the on-disk high-water invariant?

When next_attr_instance reaches 0xffff, this writes 0 (and later small
values) to disk while attributes with higher instance numbers still exist
in the record.  Windows chkdsk treats this as corruption, and fs/ntfs3
skips scanning when next_attr_id is below 0x7fff:

fs/ntfs3/record.c:mi_new_attt_id() {
	...
	id =3D rec->next_attr_id;
	free_id =3D le16_to_cpu(id);
	if (free_id < 0x7FFF) {
		rec->next_attr_id =3D cpu_to_le16(free_id + 1);
		return id;
	}
	...
}

If a volume wrapped by fs/ntfs is later mounted and modified by fs/ntfs3,
mi_new_attt_id() takes the fast path and writes duplicate instance numbers
to disk.

Updating m->next_attr_instance to stay above the highest live instance
(such as scanning from 0 once it reaches 0x7fff or 0xfffe and setting it
to max_instance + 1, capped at 0xffff) keeps both fs/ntfs3 and Windows
happy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064602.2823=
059-2-wahidzk0091@gmail.com?part=3D1
