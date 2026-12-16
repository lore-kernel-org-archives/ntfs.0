Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423377;
	b=wjFW22w4jcD8vbxWqzGlJm7aLU2fu8MaIB0IKk8UPNVpF6oePlz3Pha3iYy5UN5+IKLl
	 D2GqzCpT9Pq5mKuCdKLwxQQY9ED5rZpDlD8qYG10V3FlMGN9iIFRsTbBfwg28eIN5KndN
	 P3Q4cYf4wlF30gA97gEizFY5HwAYd+a5HhDAR47qzE4foeaFegBfZ0fDaPdlmAmesutK0
	 O4Lnt7mToyxBjG8N4R6gHiPMOs+GL/Yhd5zmPlvkc+kYzYNywdJroyTUJcOnGWjzl0j3U
	 /AFeCb9Ahz7QsIMFiRvCocFWn1HKVLqaQOHfMikgcQH56cu6M0ZTZCRegekGWrSSRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423377;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U9/UxluPrsJyVd1wSKT5FqbRrjV5D1kV/sKOI5mC5Ak=;
	b=RL61JoHO6M2oy8BorzsB66jXqXm99fbHm/jmjGwPLwKGbqx8Nfu6Hoahry/WE0Wo2Oie
	 Q9hr81iu7kCpkkvpbCV9MuRVghyH7kC6JAS3u2Bi7cZ/S8VWOVp6CyzeeaqpHeaFGXmon
	 BqhKfdGH0h+/oMjRUiXyZDR/YCwIp3D/tmtqGyzrD1FdDX4qfnCNft2cZ4olD99c07+TH
	 Jb+OOCsrC0mAKRqRPaa7pwGujLIyuAVx8NOT/YUvnuUg35ZM4s4AcUtY/TOx+7Nsgls6k
	 xY6E7ts5U7iZABf3i8M2xun04vjq8z3bCwCL+YDG0xiiADnTSBal9Lah5QOluZXpHGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etreVZ6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0805F606A31D
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 12:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etreVZ6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901C31F01565
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 12:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423376;
	bh=U9/UxluPrsJyVd1wSKT5FqbRrjV5D1kV/sKOI5mC5Ak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etreVZ6+0IperdSj/WfQIfMrdsHzK7z3b4rFDYkuhJMuLJ3UP9zeWcOv6wND7oA5V
	 bYriJrNSOGH2Lcg/rIHoOP8mtm0wzd2d3hjCDbLkexRRx21HAo6OcTtn1TKSYU6GpX
	 fUZLPzuZnJzoS5cCmKcsL4BP3R0r5TY16VwHP86r/9DiUkMa2nu0ekOXD3JJkLUS+e
	 qCOaWJXpf+cSAJOWmmUnvZrnCNpM5jeW37tPESLYK4H+2tjFBUHyNheyJNBgV5rtwJ
	 UHIXWXxqB8iATK6Q0MWbBw4/50CetJ6Bkp4YQE+367/uRgkjsNfSt7qM1jnWa9ql34
	 YjRXjKsjwQAtA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso346296266b.3
        for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 04:16:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3u05gQ64QYc9vXEQ3hUmUR/1YXRzmrnzxjUNfIWn2ELV2+VVBMjC2XBDj7lroeEg5tdYI@lists.linux.dev
X-Gm-Message-State: AB4q+uGFVkkXU9XzH+AClLtEPnxgNpXU193jmVfB4MwDzgGF1sSOr9E9
	C+c3PytWcZsgvhPGskPPbH71vUUO7BV2JkUvuGYo43NRZgxiCnERm327XO804QIihBmsrQmL6Rg
	3kjG6ihGPzzUsmktbCkCf8fFMgQ9ctv8=
X-Received: by 2002:a17:907:3e10:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c5675032604mr158043866b.8.1797423375224; Wed, 16 Dec 2026
 04:16:15 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215162040.4109321-1-foresthhys@163.com>
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 21:16:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9AfycHfk0dunCXxiDguHgTpUq00HJF_D7qnh3o_MyqEg@mail.gmail.com>
X-Gm-Features: Aa3M54pW31kDjN7V1Cc8voc-IfNU6lriOFluI0N5hwwIZot0eL6pwS0EN6fKelY
Message-ID: <CAKYAXd9AfycHfk0dunCXxiDguHgTpUq00HJF_D7qnh3o_MyqEg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
To: Forest Huang <foresthhys@163.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Hongling Zeng <zenghongling@kylinos.cn>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:20=E2=80=AFAM Forest Huang <foresthhys@163.com> w=
rote:
>
> ntfs: require ownership for system xattr changes
>
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
>
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
>
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
>
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@ky=
linos.cn/
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Forest Huang <foresthhys@163.com>
Applied it to #ntfs-next.
Thanks!
