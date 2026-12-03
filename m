Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309304;
	b=ZQ5tt4ZoG8/iWqair70s8HWoFhdIwBNtD6islNNXD0PTukt8Rpcb1fVjfLqv2oXUFsJM
	 0dRpj1ZXqM+KCI45Kj01O3vG8mIHcZRhi3BQc/KxRBfK7EqyKrUneBw2AqUt8GCWN4fsF
	 +OjpqEJPQNGj5WahHqlMX+kw2wRHYY0iOe0no9qKr/od1wOp+bG+kawe1JZCHmPzxzbcn
	 SCV/Juzi+KYk1paL+x4UI8eTj0cYKEmEp4bMJmL1+jxWsECcTYNJC7QdRq6MNxxB+NKbx
	 NUTqxATe+yY7yofurRSDM168e0888mQzhqOl9SMi6il2ZkDxcWBsRU5pn9/pV5v4Uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309304;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QUT7nCfoLiFXDILbE4WvZQJqDxtsoJXEyvTXJSv3Qrg=;
	b=QyJQRh8/UadFK4HyFHa49Hssl2e/qqZzJYTaoW+WpTiNOSK5jG56EM07H8FmNpEkwnlm
	 wKmwNbs4zfuQ3yhiFsJpIxqeKnlhcxtyRFNrMc2wAKkRBaZMLyIoZSMRX9CJWSKV73rc5
	 YmzPtf7CINV0SU1qudjy7SPm1Rmdr3LXRF5hW091r7unfCnlmPP3ANOkru+Uk8T/VWncB
	 hExBcSzbkbBsGE7gQU5x3bgYKzM1HeaZZWrjrMBFcNDLjzVRFQnEm69q2+yx85ERw2T1N
	 3in9QmaVQvon/T39/wBXl2qTiYN1St9XFzWMCIo+xEU0sef+h278lPrSrzbUYZKylhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2yB5STP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC83606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 14:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2yB5STP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1EA1F0089B
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 14:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309303;
	bh=QUT7nCfoLiFXDILbE4WvZQJqDxtsoJXEyvTXJSv3Qrg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f2yB5STPbeO6jiTYYg2gTr/v6AOJQ2AtcGtoPFxgDg4/XPAgq//UDtbftCiv990fR
	 hdLvg2vJkR85t0/bkVdB6T8RiynJHWNYvm5Qo6304Z9VlYLTNqDhkyh0UKinKuCDNa
	 3z/J+qEYMJzAhq3dLddDuud9lRe1jEtv0266VzPvY4d+p2zQSnNYMXosFTAQUOyf7z
	 gsCcq/MJyzyAWV8tH8/QQ3VRK7K1keQh4iz38193J5O+u3yRakPguENK7oCs8u3ZN8
	 XFQxIefhh5YXGrsEF1LBIxP2KILiFsSji/YIDTXRd37ijAtlt5vvq4QcqeiqJ41eSF
	 0jLPdhOJvWELQ==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so1778851066b.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 06:48:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFhQf0W37yC5/uybr4fHJlP0pTGZYDPsNTOttO+9zuCl/mXN8FIiFrFL2cA9wPJPOBNaYOy@lists.linux.dev
X-Gm-Message-State: APuU4Z/i7wmSLXQd3fsZUt9uxLU+SqLHqw8QCMcGj0P+Yfw/0W3LbZJt
	849HE392YtlmVFldttk1ZheaixyfO1E1LjQHLtubi5mWnmFwTy8BK6BtfpP/7VgflM+DuzBZrRK
	BNgZlJkZiJGsztgBnGpyGrqo0xmxCX+Q=
X-Received: by 2002:a17:907:9627:b0:c52:1ac1:9cbb with SMTP id
 a640c23a62f3a-c521ac1b6ffmr1044327466b.0.1796309302194; Thu, 03 Dec 2026
 06:48:22 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 23:48:08 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8o+9qTZNs8fBqTY9-3NurWe17n44zaZALdGuTsD9_cQg@mail.gmail.com>
X-Gm-Features: Aa3M54oWa97hVJNKSKXmBwwEb_O0sE5LW1mWtelnQ708SLfI2o6I3Co_h70hFT0
Message-ID: <CAKYAXd8o+9qTZNs8fBqTY9-3NurWe17n44zaZALdGuTsD9_cQg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: map a read past the end of the runlist as a hole
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ernest.borowski.git@proton.me, 
	ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, zhanxusheng@xiaomi.com, 
	syzbot@syzkaller.appspotmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:24=E2=80=AFPM Zhan Xusheng <zhanxusheng1024@gmail.=
com> wrote:
>
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
>
> ntfs_read_iomap_begin_non_resident() maps at most the rest of the run
> holding the offset.  At or past the allocated size,
> ntfs_attr_vcn_to_rl() returns the end of the runlist, whose length is 0,
> so the rest of the run comes out negative and is returned as the length
> of the mapping:
>
>   WARNING: fs/iomap/iter.c:39 at iomap_iter
>    iomap_readahead
>    ntfs_readahead
>    read_pages
>    page_cache_ra_unbounded
>    do_page_cache_ra
>    page_cache_ra_order
>    filemap_fault
>
> Readahead gets there when the file shrinks after the readahead window
> was sized from i_size.  "ntfs: trim the sizes after a short write"
> makes that easy to hit: a write that runs out of space is rolled back
> to what it wrote while a MAP_POPULATE mmap() of the file faults it in.
>
> Map the range past the end of the runlist as a hole.
>
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Tested-by: syzbot@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Applied it to #ntfs-next.
Thanks!
