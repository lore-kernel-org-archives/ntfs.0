Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816979;
	b=Q8pYPzkG0/CMQCW7GxaRTq7OUEO95r5uLsE9n247a9SdArjR3akspX3XSxcaNpE6RK//
	 ks3lassivSd2GlbvxF5tSmQUmmfybgO6xbQZP7zMJQljHMVuZDm7TLRliRZWQNWFKl6li
	 rgUM7dBJ1qjbLs4cwMbufKYng63q6GvPt/oWzQx1wOVNWYdv77RTX+7VXdEqjj/ClnuAK
	 l+dWHKZNriHO5efVPzpSJuuvkMsirG2PKH5JELQ/ky7xfmuVdeMOMOM7mfgJIwRuYgihv
	 EzOZ85DVUErq3bpWMb9QH/L0SOv8uFzT7CJ0tREIpL89kEw9DiP6acZQCYxk4dJwRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xhFIx6Zqeb8WmSRNHQVThR6iuP49WiRxhsmilxBngP4=;
	b=hCIL1Wd7ao1E2agjS8fckVvYzIU0pIN0Mdrs31JNL/4AJuzMSGgvntt6Bq6xMr2DWh/w
	 GUxcSkMA6qAQ8lJcJmWl3LB9r/boI+vG+4oDEDxeXpbSaEmvSInJfxfceMkIYrse3ncms
	 jA5LJ9ONqP7d4plumRy6y61AMwU0aFpSsgbsgmzIIYU7Pu3k6RBUkmQLYYdjfwqGQi1Yb
	 CUOLS+bO6pEH/cTxvX7k+o/yOXxERV80epuyyLKmlLId6Gj67+1ZAUYEUDGcP+DbRtJxw
	 J5ZdCr2j2wjJ80qO7ArogrgXH5EpOxjZU+K6biQmk7mw0z9yelZyaylZPkDdYow317w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEpclzrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118E1606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 11:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEpclzrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E30061F00936
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 11:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816978;
	bh=xhFIx6Zqeb8WmSRNHQVThR6iuP49WiRxhsmilxBngP4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DEpclzrkPoMp88mC9vjfPZ1GlIFBj0HoIyAR+MERCxlex92PbIpVEHxgnzoVgnI/C
	 RYD9y2OyPUp4T0ebiLXCgfc13pymX+O9MJF0NYq7hfTu0dYU0a82JHfk83G5Y65DhI
	 8M9ehzQ6bC0C27+IFuQjpoTM1Fap7FudJ5nDRkDhyDibbq8b/GSMO+6cd1JEBekwGj
	 N6EnJd1IyzT848so3n6mBtad20QiyP3gefMp0y6gJeVzt8kVKO3gT8clO3hVFDKW1+
	 qdBwu4H6YfZhob9wacE6c96q6uebp8Q37CE0dBl83hKe8/bTLLuXko9A/MvfiJXP3N
	 AVS8g4uH1AQPQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a192844so106497766b.1
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 03:49:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZUQxSnpna25+uZnVlNIOl1W7Aydsx7jLT4vyMoEOFq+9mUvzSO+PHEltpNmRC3VPEoKJw@lists.linux.dev
X-Gm-Message-State: APuU4Z+3VyrLvvjW5QFvruH6Tj/0R4wnG0n02H5rckvNjhU/Esa6FkGS
	magzBm0ffjo1naZ0Yh/v+gaY9umbO5v2XcFhHv4esaOvvBSK5Be2TyU4o2doAkhpcgz0xCpqQG1
	DpUtr+SPCXccs6RaxHLlM2Y2FSEhL83k=
X-Received: by 2002:a17:907:c23:b0:c55:9bbe:99d8 with SMTP id
 a640c23a62f3a-c559bbe9b4fmr121906766b.37.1796816977582; Wed, 09 Dec 2026
 03:49:37 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 20:49:23 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8Xin==1XqB+b5mEbbns3ksZN3WEdo5jE6h4_mQjXq1Kw@mail.gmail.com>
X-Gm-Features: Aa3M54o4zcgKJaqIUyZnE_8ToRl61eXscqaQFVc4iS5VGbQpBJPmmdhL8jR_3-E
Message-ID: <CAKYAXd8Xin==1XqB+b5mEbbns3ksZN3WEdo5jE6h4_mQjXq1Kw@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when shrinking
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:55=E2=80=AFPM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
>
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
>
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!
