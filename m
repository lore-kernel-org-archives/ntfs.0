Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897570;
	b=rshT0nPS5YzSW1QEQ8iaS81QSlKJGQu354FoALs3wfkYX5+ND+zder+wdmJzBWQCZRHa
	 2ZYbXhiViUaaU+S46E1XSHi2FqbW4Vwl9181mnaWbDTxG+pSmq+sr3JxIVPi7dWx3N2yp
	 MgD4Eg6CrdEs/OyDhD1iq98y3/qLVPVbzlro7elYkqpGBT1cXj2GIlW1Ng0jn4gaOfRs3
	 wqnbvSHJ2e1Lvq26Ky0jaZVqCgwrC3QglYOH8/dAN62f6Qf51c+Re4kgzX6x3tUS3XsaF
	 aVz942Zri7jbEbMF73OCVjzHUwFyuAqggZ0qYs0yBQdgMt4YDOq4VGxNYb5QondJd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	b=Wqu7rEezWmWn6cEe1lifnHDN/j+URvZgFMzmuREuM7VybHCEXu8JXIKse6imB0rwnqCw
	 19u36aAvRQAQLxN8sAi2G4jOFS9xOB6Bdnq8Tkg3wwle9pNq/az36vYxTDVnFWGwlAsZu
	 wpgcwcLc13aCNTtM+fgSLlmcb/SsKznmFJgujw/vgxus9nwWanJ8Cw3ABRRrRziuSrU4o
	 uEZdiOS7qBY7Yc6Uk5Et9cBLFf/Om2okYRRJCgPTAABBqeoQYiCnMjXRU6idTYtGUbGJE
	 /X/YvGRUzdvY8wjtCx68Syfm/Gtmcscsk08sl1G/0FFSq8uj6MuF7R0CDV1QzbUih9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39234606A334
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3251F000D9
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897569;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQrpLcO1gSxXK8abVb3qtoVqhZFipxud9ZDIUVGtJXpfYbAwOgqJObsCB9ZZeDjAZ
	 OIXxH4OQ6C0UVtoDdXIRT9348fsV6Vn91DJ1mHURoBXNNavT8by4TGnNk5UG0Pmf+B
	 llRPepiAQDU+dWCgMTB05khvZKb4JgqolfJbD2wOcrFf00itHYw1/r4TrXyehdY8D/
	 KeuPbCa82ZxLVzwb42KPFbOQK92CSbdRxIf4zud6JtzpUAP3/AtE79/zDjZgbYVjkB
	 rhbwcBtdejvWEbbeOCbmovy/zFP0GV7TTpn725runfmZwIKahX1ZvHgqM+YZNC0XJ9
	 O5QnrQ5cyURWg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so45228366b.3
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 15:59:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsgegNtaZktiAP4fAybrpkj/iswLq/Jq6xpGhxBf58HEtYpDJeywmwG7S/1jV6RMyFK/Jq@lists.linux.dev
X-Gm-Message-State: AB4q+uEup8AiGWsPZekgRcnnjkRvHPB9AdZvVUQpIWm8vR3CHZxf9bQT
	9BkcibzhuG2maOVY63Sa4o1aN9AM8stMYyLMVda2hONFJYf0FV/xbF8Jhdy45Kgq5z1oJRTf+fz
	vuoicy+tp3InlFssS8+bsr7EIMzGkmNE=
X-Received: by 2002:a17:906:7954:b0:c59:aa6e:e4d1 with SMTP id
 a640c23a62f3a-c59ea81d294mr5678766b.36.1797897568475; Mon, 21 Dec 2026
 15:59:28 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221220001.46608-1-evanfengff@gmail.com>
In-Reply-To: <20261221220001.46608-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 08:59:16 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
X-Gm-Features: Aa3M54oM5uYrEXe90wr42KiESe4v2ETqVHc8xlKjf4To7rYdWdCqCKHCQwDwWHc
Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:00=E2=80=AFAM Yifan Feng <evanfengff@gmail.com> w=
rote:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Applied it to #ntfs-next.
Thanks!
