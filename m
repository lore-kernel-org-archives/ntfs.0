Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163820;
	b=00nchH6dvuxV/utOnXkz1e+tqkY5MiRkpcYcdkzfR2TnB5N40ZD2HJ5g+KE+Lv7Y6T88
	 cT+zHSNRNHz93ntaD5/9s5D0yilPIWSzIp7YOqp2COuw2gU17QcQ4NR2NBfUERKdmPmWd
	 WvTYexrTklqsor3kGZ03jrV8jWodXxQ8WKkIW3IRNliUHp69EaQKaAFF37jZoH7nTCPl1
	 jPNX8XYDZLJyq9j06aPqir83HaY/SGPeeaLkp7Ne9lnKGNbDFD4WuIRpERL2Iag27llKH
	 rGEfGFBcZ1+/Vw5IzHbhDOniAC28xTIhviZiw63Er2FPLsR+KejOIXXSrxHCkokVXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163820;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6VXsQQjPt7RI9E3b7QG5aGcNJ6s3AsLxidHlLgxvewg=;
	b=dGIf7mK2S7oItcqCf08u0RQoh3UaFNEHhq1EIgR9h05VBoTgSCeaXkXaEm1KiQXjwEek
	 jDXjH75MfbZUYbWdHcjVhwsFS83aXegSMD+mW0vJg0CoSV6nOBQwDxJL2HbHbD3r4C4MY
	 9KehyDg9x9dWxJ1HKByKycIRX/hrbgQQHAXu1cInBhxYrDuj1KbBBvUJqwiaNtPhKtBn5
	 7aO+3KaW/zSnGeBvRZ2mM1Xl8BtzGMzmk6+//f1DbGbcGaRNAFIWyceEsnsIoWhfrlpQM
	 zCd0zZShxKD2gIcIAwD/vvgLijQ1R8qw+U3RtwmbTv2PaSXd3mpCgkZFBHS+eO7smbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhXsU4O5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50E0606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 01:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhXsU4O5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6086E1F008B0
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 01:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163820;
	bh=6VXsQQjPt7RI9E3b7QG5aGcNJ6s3AsLxidHlLgxvewg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WhXsU4O5F7wgViTra0Zg1ApXZkoHyrJLhZYQ1jKvYb/h+upBOrHq4X90ypUqtdifI
	 CwYfvUFdkc08/zQVrB/FCm0vj84eifoGWgCZR9ywOops42l5kLSCA++MtPJCO85oq7
	 o5KxEaJKKVeWaatSNP47bGXtd6N3xN6V85+7ORcpnDu+O0XIyi1ew0O52PTxtw3sRD
	 Epp5O3b7uFXMwgnlkHmjJSHEG87g31XIFTfwfhKGlKwSaIdXoRqM9R/ktMBxLptYNz
	 mYFsnYc4Bgd6Ui+6J6zYVWZ1/Eou2pfG4NCcoGAkjoq1LnZpk6AVYZiUuJO7UbLv4N
	 nKapTF38CcP7g==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56c8410f28so619990066b.0
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 17:57:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdpvGle/YwJhyWve+tCO7v0ZYHC1SUM+InsHubBlwXoUnRXh0SoOI7HIgDCHW7YdO95TD1@lists.linux.dev
X-Gm-Message-State: AB4q+uEB2rDvEntky90F2IW9valEobHiwtKv8rZlIpzIcMqWFZeGXN7u
	em+aH4TuP3Hx7YHpp1HLYU5yS6wPI6XQ7vWSd1ruRMlXRfItpCdSs52Jz+msCeNZWUWMReteJTc
	+b/kDpD9us0j+iC/yORoX+WfQOshBGm0=
X-Received: by 2002:a17:907:3d52:b0:c55:1e95:d68 with SMTP id
 a640c23a62f3a-c59ea827582mr711599266b.23.1798163818834; Thu, 24 Dec 2026
 17:56:58 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223130936.350622-1-holyting07@gmail.com>
In-Reply-To: <20261223130936.350622-1-holyting07@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:56:45 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8R5YvWdh63=uS9_t09hDKqNQA_vQ5YwHC187bvkriXvw@mail.gmail.com>
X-Gm-Features: Aa3M54o12UWz7dOoipQBJks_J5J1ryb0U05iNrqsAqxBdJKZfit7TgZgHF_dV4Q
Message-ID: <CAKYAXd8R5YvWdh63=uS9_t09hDKqNQA_vQ5YwHC187bvkriXvw@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: remove the extents when collapse range frees all clusters
To: Kyungjae Lee <holyting07@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 10:09=E2=80=AFPM Kyungjae Lee <holyting07@gmail.com=
> wrote:
>
> When FALLOC_FL_COLLAPSE_RANGE removes every cluster of a non-resident
> attribute, ntfs_non_resident_attr_collapse_range() skips the mapping
> pairs update because allocated_size is 0, makes the first extent
> resident with ntfs_attr_make_resident() and frees the collapsed
> clusters. ntfs_attr_make_resident() converts only that record. If the
> attribute has more than one extent, the other extent records and their
> attribute list entries stay, with mapping pairs that still describe
> the freed clusters. Once those clusters are allocated again, two
> records claim them, and deleting the file frees them while they are
> in use.
>
> Write the mapping pairs also when no clusters are left, as
> ntfs_non_resident_attr_shrink() does before it makes an attribute
> truncated to zero resident. This removes the extent records that are
> no longer needed.
>
> The mapping pairs update stores allocated_size first. If it fails after
> that, data_size and initialized_size on disk are still the old ones and
> above allocated_size, and the inode does not load after the next mount.
> A collapse of part of a file already has this problem. Store the two
> sizes before the update, as ntfs_non_resident_attr_shrink() does.
>
> Once the update has succeeded, no record maps the collapsed clusters.
> Making the attribute resident is optional then, so do not skip freeing
> the clusters if the lookup for it fails.
>
> The problem was found with an AI assistant using a stress test, and
> the fix and this changelog were written with the same assistant.
> Tested under QEMU on x86_64 with KASAN and lockdep.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
Applied it with Ernest and Baolin's tags to #ntfs-next.
Thanks!
