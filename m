Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025475;
	b=Ky5UtPEYA93ogcIVDt7Oqj4NkzxtlU4B5ofEPD4y0SqHDmhQYPYYLGWfGywSxAXDSXd0
	 zhV8aNJdfEEczSXpZ5qQNfut9u5LILxYt5vr6EXKHq9WAus0BJ3N8c+thW6/DpEaII22/
	 FUjDiYmdYW2dE/Ed5VYFXEBg2IgYPlriSmGh/92c34gscA4XUiSV1t2v9BOFu2JwjFkoJ
	 7RUrcfwj5RMI1F5mjuKYNVkCmUeqKTMMvqNopCf9quurtf3qPfCfaYj1Cfbd+0rVAnW6f
	 f0ZTlnoALMZ/2WykyQoUdHvhBluh31ljFzWpu7j83Uwrm2j0Shjgp/IBzOi67vclwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025475;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SIp96TTESyYvpmNqxAvny4PcbZBab0p7mXiOWjWi1Ac=;
	b=iDtRtaX8GUwgyyGU3T63TUwrPF51YNVLSgQfxzM5ih3oDBb2trm/mfvDBEa468YvQwez
	 VGed5e8osvRGkreYXp2QqhLWCSFY31zHRpcFN9RCITYBo4QuoUyF2b+s8aNgxuvaScNZY
	 sdwPGcxUiTLPEa/mSgTpsf0ctrYSD90OEaOIVjOOGpz4gARE1G3H6nng49i+nbnMi0660
	 s003C7sZo+tGvv1gvgAvUzX9Gsu2eEBWtM75Nqz6TYcjC8cPrJKOlwN8srxT3ze8PSiQ7
	 HeJUAehEXOw4/b/t/CYtqySOMjjwTo78YkEWQk3MvxgWwETcJCYR5cahaU4DRUaurjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+Eahc1T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF7E606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+Eahc1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBBA1F000DA
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025475;
	bh=SIp96TTESyYvpmNqxAvny4PcbZBab0p7mXiOWjWi1Ac=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=F+Eahc1TG03VGECJfAdIZuy9p6iVj4Hgu7qjSC3Q53UPfmTgca07hK2j5N5dxAPO6
	 bKUKea9uC97SeQpPjQPyXulbHft5VRgSl4lJrhjfvytGk3VJO/BxAD2snQavsXSghH
	 PPhNIG5Va7UOCQ3JQsEb5lIhj8jlqC1+jMgtqpENpTdUBRRNxzNmVE4VGZdo2VHl7A
	 CPq3UA18zkWoaXRLmb4oiTiXrYPDDIjxD7oQYd3FUzSyAM0hMJyaO3OWRSAVZQCc1D
	 oQlk+zCgsEQBUzytzqbqfITZskwuB0qexSKqIXoMen4yyouTQz54ytASqlL3pebNOr
	 0eCdQ/PxH69OA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599d98db65so233421566b.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 03:31:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEeHkc12GUkt34ZHamqDNObrMhm7CcPAy+j4yTmnaZ0mJpDU+dn+0qVYeiVBgfXPgfzgnAq@lists.linux.dev
X-Gm-Message-State: AB4q+uHzi6YZjTmd890NNqceUL9HnadUSvgGUQxYtAmTnVGREuJrGHvc
	n47AbT8gkC2EgmwN9nbYhOR2Koko6jbfR5DbFDmPR0tcXsJSQxNu17Qby1BHJkgDlzHcUnGS0FJ
	Fa1bQBkG91WA7NmjlWijxeBqjYtm+Z94=
X-Received: by 2002:a17:907:da2:b0:c55:9f2c:c351 with SMTP id
 a640c23a62f3a-c59ea82a175mr378859766b.34.1798025473822; Wed, 23 Dec 2026
 03:31:13 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222123928.3102831-1-holyting07@gmail.com>
In-Reply-To: <20261222123928.3102831-1-holyting07@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 20:31:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9CezCMCbQ0kPg1N47wWE23zht1F4vsq7rMT4n81jGFOQ@mail.gmail.com>
X-Gm-Features: Aa3M54ojxvAKv5c_n1fZW4W3X0oDRqRKJ2cV-W0YquRs6xOM6x8Ge723EimhEfo
Message-ID: <CAKYAXd9CezCMCbQ0kPg1N47wWE23zht1F4vsq7rMT4n81jGFOQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: write back the old mapping pairs when attribute
 expansion fails
To: Kyungjae Lee <holyting07@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 9:39=E2=80=AFPM Kyungjae Lee <holyting07@gmail.com>=
 wrote:
>
> When updating the mapping pairs for the new size fails,
> ntfs_non_resident_attr_expand() frees the new clusters, truncates the
> runlist and restores the old mapping pairs with
> __ntfs_attr_update_mapping_pairs(ni, 0, ni, true). The update fails with
> -ENOSPC on a full volume, for example when no MFT record is left for a
> new attribute extent.
>
> With defer_attrlist set, __ntfs_attr_update_mapping_pairs() returns
> -ENOSPC for an attribute of an inode that has an attribute list, but only
> after ntfs_attr_update_meta() has changed the attribute record. If the
> failed update had made the attribute sparse, the restore clears the
> sparse flag and moves name_offset and mapping_pairs_offset back by 8
> bytes, then returns without writing the mapping pairs.
> mapping_pairs_offset is left pointing at stale bytes, which are decoded
> as runs the next time the attribute is read from disk, so the attribute
> can claim clusters that belong to other files. If the attribute did not
> become sparse, the record keeps the mapping pairs that the failed update
> wrote.
>
> defer_attrlist was added while this restore ran under the read side of
> the runlist lock. Since commit 768c6f5fab58 ("ntfs: hold the runlist
> lock while expanding a non-resident attribute") the rollback holds the
> runlist lock for writing, and ntfs_attr_map_cluster() restores its
> mapping pairs with ntfs_attr_update_mapping_pairs_locked() under that
> lock. Do the same here, so the old mapping pairs are written back in
> full, and mark the volume as having errors if the restore still fails.
> The deferred check skips an $ATTRIBUTE_LIST attribute, and with
> locked_ni =3D=3D ni an update that would have to grow it returns -ENOSPC
> either way, so its restore works as before.
>
> The problem was found with an AI assistant using a fuzzing harness, and
> the fix and this changelog were written with the same assistant. Tested
> under QEMU on x86_64 with KASAN and lockdep: with the change, the
> reproducer and an ENOSPC stress run of writes, truncation, allocating
> fallocate and named-stream writes leave no cross-linked clusters and no
> invalid mapping pairs.
>
> Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock=
")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
Applied it to #ntfs-next.
Thanks!
