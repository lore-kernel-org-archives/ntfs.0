Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125936;
	b=a9UFP5sAVSDZNQkwu/bSVZVZo6hKZAkkoa9QsSOszBlNWND4hZ1BVLb+i5R5ijog6Wn/
	 s1D0cB2QaaSz9EkvM0LXzWYmG+E7Hruxq9Wm/9ptE4fIrSnRkUhs5Ueu1F7W/djf35GVx
	 ifXiX7OHQ9p/7mmEFwFWwXfFKqoUJaHsvdI1YjKenaAxJfexY9yd2v8//gB1qK5wneWVK
	 tAVAI5855MeypXkNC/SEFpQsZSFBjbJYPf02ouRj2SBorq5ysKN/oZvNPRIQXtL0VRBxv
	 BvW6zO/ARSbI7CrEfA3Fy+adnAbKudcPtVzNEPKsWC4/w5bTi7AlTOnCdoLvhtsiRBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c13wqpI6VYiaothI8UXaMY1ImJbKoIYHHnHM4UB5Nhc=;
	b=E3GnEzVNj5JGcachYBJ4RAVMzYMCt55hoZ0ZjUQN5SKvGoB1e5r6WtFEbmWDWHWxlgW6
	 lnuxqKIdAMtMoIxx82+n3g2q/pLICX6uZ6J3ogsOlRItjgCqTdWIbYGiKdrmYhUnrzkSE
	 vw+DpZFt7v1kgFlUtPS87pkznet5fLbDQKVxbSpHJ9HzChl6SJeY7d0fAanb4kLaEIxwK
	 Z76r0fzZ6qEafK6XySE+sdviFpvSq2exWTHojGEFKkhJ97aGYPlTd00jxcXnpEMFyuXDP
	 ydMtPq+FI7MxiTpzBthtjcxvFV+S3Cu0UBdLtUI39xARFUr4RkjlGRD1gv/ZK8x1Abw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXybgaUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC45606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 15:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXybgaUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616B01F000DD;
	Thu, 24 Dec 2026 15:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125936;
	bh=c13wqpI6VYiaothI8UXaMY1ImJbKoIYHHnHM4UB5Nhc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BXybgaUkDIkJ356hJGYAIc6CetIFiCQt98M9aoltfMyIyDEBtgrSSUJhaWUFSB4Z+
	 a3VhDjZPss0NgiPeRbfRxC9gdXSy4HJ04RoqJuvamyg61QNcuKuozodaa/+WntJ+A/
	 uDOskN8R4WpJy8niEKUOKP5UahueruHj7xUBfst3HjHzVJP8gtl6A7PkrJx9RCoLUi
	 R4OHERqUuD1LmUc2U1mE+p9MNH0mAWMt5reJqlURyT3aKeps7ky1O+BtOjN7P2EzPa
	 G4pR3T5Wpc7Rl9IlEyFjav2BvvsDciCHwAYonHFpmgW79V9kw9m7vxl7UYHGC3HJBM
	 upslF+q207YNw==
Message-ID: <sashiko-outbox-287467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fs/ntfs: fix invalid name_offset when an attribute
 becomes sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhu Tianhao" <zhutianhao75@hotmail.com>, ntfs@lists.linux.dev
In-Reply-To: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
References: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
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
Date: Thu, 24 Dec 2026 15:25:35 +0000

> ntfs_attr_update_meta() converts an attribute between plain and sparse
> layout by shifting name_offset and mapping_pairs_offset by 8 bytes (the
> size of compressed_size).  The shift is relative: it assumes name_offset
> already equals the size of the non-resident header, as written by
> ntfs_non_resident_attr_record_add() (0x40 plain / 0x48 sparse).
>=20
> That assumption does not hold for attributes created by Windows, which
> writes name_offset =3D 0 for unnamed non-resident attributes.  An unnamed
> attribute has name_length =3D=3D 0, so the memmove() is a no-op, but the
> unconditional name_offset +=3D 8 still runs and writes 0x8 -- an offset
> that points inside the non-resident header.  mapping_pairs_offset is
> correctly moved from 0x40 to 0x48, so the Linux driver reads the runlist
> fine and reports no error, while Windows chkdsk rejects the attribute:
>=20
>   Attribute name of type 0x80 and instance tag 0x3 has a conflict in its
> [ ... ]
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: WorkBuddy:Hunyuan Hy
> Signed-off-by: Zhu Tianhao <zhutianhao75@hotmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SY0P300MB03126F449B=
D4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM?part=3D1
