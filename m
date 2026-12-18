Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595304;
	b=liHtjT9d3oI5yAqlToi08+tieFP1lyPfFJpzjJLHxP0xgNJwPyVJMcuMvXgaTDI2EZQF
	 YEPRIKjr9T8Mj5Xc1y/XzXuNy4y6cVdr7aBcCZU+AAUbPM6mTA57Ch8wAcXdDv9njsNNi
	 xo87MB98iKwWoKFRl+pP+ajC1nTadsQsKI9b2u4X/JYCwWsZipAg3B5uRsbFZ1RoU0JsG
	 +aaLD2Bv9xglhdIhiWIKjLMVxH4eIoCByMogiE4uva4rkFZnjHdxFAvkhQ+ei346ymqCT
	 bWYHrXqBlHorzEYbg5wdUYG5CctUInxFnQtZjT0w8PAdGZLqG20xf8JARSURSesqqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C9KXozAIVBxoiDdmxJk6lJobJfAb322BGk19RkAyY+M=;
	b=rsmM90wUiC0yPXazBthWa39qOjsj6IP3ohRCxP1kpnaRlvllH49iPXB+0Ci4tuhlWn0J
	 3ORbDzLJ19T596sqJVfyfg4Am2DVNtc8Gk8cO5xMB9idKWaEYLZvAYglij8wX4dfVAlLt
	 Ej44evWMiHTNWolUhHTR+u8n18DNCGW/hzmyq/4DAxCH0jLL4qqIVJ70qdLC74FXZhrX/
	 /w90t6Ffwq3+goYZZw0rNTIzCiS16wnH3VTQaqFCtNcXvJ83iwTICyVd1rvoZIbBivvHZ
	 0F7iD8CcKy7BhkqdQq0hPY8Zghx3OvOpGdPdW9R/n1jcyou/tU+CM4XzPsVjmypLwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/OkkyT7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E39606A68D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/OkkyT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7797C1F00AE9;
	Fri, 18 Dec 2026 12:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595304;
	bh=C9KXozAIVBxoiDdmxJk6lJobJfAb322BGk19RkAyY+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/OkkyT7ukdhFtqJ0xyohz6tzQBw5VWcREFXlBxbWflbn/Oy/K9gbXcq6Lincp+7s
	 39+WEG+J16M8kAtNJO5S6APPCHaznjpHotPoy10VoOej7Wn9R/frEdoYliLoB6E4qH
	 MswpFL0ghZDq26yz/XXHHJRzwUKnTNN8SOGyKYFGnmrrcTBwV0EaiG8EEljFnSBMnB
	 latm6bTx6sQyI8ihReMMR47o8BV5FDjnjoO5d1XtjmHjUtCgyqaCMcHxedju1KGV2J
	 EAyDKh9UcKBTBYUNNVxiHR8hc78svEL1n5qn319CUJcizcT8pvcnSFBKx3s7nw3pvS
	 4G4/r4KJ5D6Pg==
Message-ID: <sashiko-outbox-277533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: remove unused ntfs_pidx_to_cluster()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218115541.390088-1-holyting07@gmail.com>
References: <20261217145211.213495-1-holyting07@gmail.com>
 <20261218115541.390088-1-holyting07@gmail.com>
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
Date: Fri, 18 Dec 2026 12:01:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: removing ntfs_pidx_to_cluster() breaks fs/ntfs/inode.c
  build
--

commit 24a3a6da881fa2355ecac2d582982fb8827ed4ff
Author: Kyungjae Lee <holyting07@gmail.com>

ntfs: remove unused ntfs_pidx_to_cluster()

This commit removes the ntfs_pidx_to_cluster() helper from fs/ntfs/ntfs.h.

> diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
> index f33df986f5eea..6de2bdc22f25b 100644
> --- a/fs/ntfs/ntfs.h
> +++ b/fs/ntfs/ntfs.h
> @@ -134,13 +134,6 @@ static inline u64 ntfs_mft_no_to_poff(const struct n=
tfs_volume *vol,
>  	return ((u64)mft_no << vol->mft_record_size_bits) & ~PAGE_MASK;
>  }
> =20
> -/* Convert folio index to cluster number. */
> -static inline u64 ntfs_pidx_to_cluster(const struct ntfs_volume *vol,
> -		pgoff_t idx)
> -{
> -	return ((u64)idx << PAGE_SHIFT) >> vol->cluster_size_bits;
> -}
> -
>  /* Convert cluster number to folio index. */
>  static inline pgoff_t ntfs_cluster_to_pidx(const struct ntfs_volume *vol,
>  		u64 clu)

[Severity: High]
Does removing ntfs_pidx_to_cluster() break the build?

__ntfs_inode_non_resident_attr_pwrite() in fs/ntfs/inode.c still calls
ntfs_pidx_to_cluster(), because commit "ntfs: fix bio sector and length for
unaligned synchronous attribute writes" is not in this tree.  With
CONFIG_NTFS_FS enabled, fs/ntfs/inode.c fails to compile.  That prerequisite
commit needs to precede this change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115541.3900=
88-1-holyting07@gmail.com?part=3D1
