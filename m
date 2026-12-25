Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164948;
	b=Zpwu7EGx+Fd+GWtxETTXZSy4s7wAWWpvlU6I3gTEHtutfoPcQ6MvFOqykvhNPRObCMwf
	 d0LrS528B5wwoyAlfQjGIVTJeFhcOlqCUvvcuhiYxlkKNq29cp8Ltw+VVrciHGTYMx5Eu
	 TPGsKMAkpBhwEJ0YkWgJCQryyvThRaEXKfmPWSmb/TKuWPaHeiq1XpW+JIhQEI8FapJBW
	 VqG4DgImCEt44MDtUEeLxLJxQyAfEoDaM58VgM66lttUbjOccioKrtj/u9kCWOnXdJjI+
	 ZRaAoZesPAfraiezU4EQP1pQU9I/V6WdMuZIaL3N8H3mY20wTZNLe0XZJ9OuVtJgGlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164948;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	b=PNDfx0Nn1DyGukS0dEUF7FYf9tRkJvhUe1paQiAL6YwnV9fy80MCLD1+4jaBc97/F6Je
	 hmY2pWlI3nWpy/Yz9KzNm61emzTyrX/iTuLpv/7IuaSWGF54sqJ8mBFpx1R451na4H5BH
	 VYcxoy5E0ekfGDc4jZ3AdHQUTJh7ME7lzydO8irEWOhTeck8zvPDSlEevdZ3aAteDEQsM
	 qFcgZMRnqL8QglDjj+MCQLwkkc+HWNODDpjiFI32TPP94SGNeu/VDEcEW3FmPvrX2tnSA
	 qLVZPIgyx2Coyvh4RAcCjIeNsPIjo1A7Ye0kMl+JhrfvAG4qviGRqSXvu1MNwjflf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7988D606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1171F000DC
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164948;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j+l1edSBqajJlpkyVeUw3VMMUY2jPnVpsHVYezmFBNZIlqDx0oJMGx919295GGzUT
	 TmBBpuVnbZtSRsEieDwkU1bAAytFWZkDPX6xF+kEPGZ1AVDgBeVFu0YZe0VMmjel9Q
	 WB9jmfLM9Oyzj7AObWScxmULnMGsO+qtRgnrhoespmRnpGCUQjkVLZb0A2MGMXlz5s
	 E90oKm6n0hMdbnsK2XVgka/6pklJKbQYpPNELVbUSz6+P2V+rX5KVd/jyk30it7J53
	 KXe5oBtE9mfBBaExQ/7og6dDN7aWVgVhor2OXCZGGUean7eTpdLYDg7TSlkNnz9zS1
	 LcSmE89eXApdw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso493401266b.2
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 18:15:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHrnNcZXt14bYIP4HrjBrQOGqV4XgkGOj1RQYoVH2sNh/qy7ozqpLBGS7Iytm28eeTsQwFh@lists.linux.dev
X-Gm-Message-State: AB4q+uHfYsvc+/RUJ5BNOljVUfpEk67SUjO1JxvKjDFsSasyW12+v9a7
	cxADaqeZh6r2FGEdIVDdl8P4jXqY3Wip0GgNa/uLDgEqCKVVpPrjFj1z/BAG3hegXZzGuSCGDBi
	ECGpoxFCzLE3uimusq4s2T0UPT6dZZ9g=
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id
 a640c23a62f3a-c59ea818facmr696062066b.20.1798164946783; Thu, 24 Dec 2026
 18:15:46 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:15:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
X-Gm-Features: Aa3M54rLBsxBjpns-X3RIbYNQZsVAO9us5BQHUUyLk4AOmbow-V5104CTdBBiOw
Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: validate collation rule of view indexes
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:15=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com=
> wrote:
>
> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
>
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
> $Reparse and $ObjId system files, and reject keys that do not cover the
> file_name_length of the file name attribute in ntfs_collate_file_name().
> Pass the real attribute value length when updating file names in
> ntfs_inode_sync_filename().
>
> It is still possible for a crafted $Reparse or $ObjId inode with an
> unnamed $DATA attribute to skip the view index validation when it is
> loaded.  Reject such inodes when opening the view index, validate the
> index root and entries and their collation rule in ntfs_index_lookup()
> and ntfs_read_locked_index_inode(), and reject unsupported index block
> sizes before using them.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
