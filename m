Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531947;
	b=J3arMMws5CExCYZPffWlxK/qqEoS1UTwaVCCNjqHyDXOyR0qKtDAZUYXamfRQBTF4z9n
	 QGnNvxGQmpd5nepgBb3GSZOJN1s19RiRYgxjOZRom6u7QUdOwtL8NKSDhTq3IiUNjGF8G
	 IsH+crmBFepZC+QZ0x7gB/5bUjcP27kogOlpA0geKUjK27mgIhq+qBITHh2Xcfv1fNs/G
	 dzlzzhpgiST13gzYtCKpv6CVe9iI60bhIQiylu194TdtCp2B96RdpeD9PaIuzuEcUAIBX
	 s+K6CYgPzMPvnlKWp3Iyi/BnteZd/E9Lbe6nwkKB6sdI7CZ4APaGNShjDozsU6kzIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WM/MYhR+CXtiycyAAkw7V46BKCipZ43dORqkImtQ5ng=;
	b=DU6Ur5WrUmkp0mQqyUUIZ6Z7/ymiC7I0QOc1/YoJUeXKta79gIuKREx9mNtz0xqnjoTh
	 fh5tQn1uq1F4AHwzpJTFl0HAEBxFuz3+ktU84Ms9jQZORjx4s7hB346HxB+P4gkbtLc7T
	 Zsj8kYenNFCyOQlUHWPRHw4CeVHICCYOBmvxn3AZmzidSpvWcrLMnsVDEVLG9CDSh7I3z
	 loACMfFDOYIWhGwyDftVmDr7uDMfuqX/7rTNnkpqRpjJmflBcpxO/4D7XaR6xL/ov5hIX
	 5YC5lIT8rMFbM19eEd+VvR5AKoUeeRvIW62cBmVX029WFWDSF+XTXBrsefVEGMXpxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxRnaIfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66024606A683
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 08:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxRnaIfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381471F000DE
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 08:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531947;
	bh=WM/MYhR+CXtiycyAAkw7V46BKCipZ43dORqkImtQ5ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cxRnaIfg4XrLfPH5Tdsf0xY49cncwWEZpmL5YXY3VXgGLDJG5dxaPztZHMNgm9mH0
	 hK7KBf2exd0PcYqF2WP6ad2LQ8sXDVx8yynxo0tkHk0sPT39fDCSXS0cjyyv7TTsZc
	 0+PvUYgMs9uKsKy3rRxZNGn0rN3pxmn1nUsLPzK5NyB2NX1T+Zw23o1tmcSRTo/P/k
	 OQOLRFUxeiJ7iEsgqANV5vW0yfLvX6KjU3OkYbKJDfYrFcATGehSimzYIJovX5ptli
	 Na4iYSUAtrTZsj8peTwlxAEPTcVK++ysXTkEzwIVLcsS5/GwzViwBAtZGw8qwTMZs1
	 GpFK1+keW24gA==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so9575226a12.0
        for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 00:12:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxV4oIx11IRz8Ja20r0zo1IEt0GjLfDK0ybHoWk5Kx+jeRV+dbBh7HCdf/j58lP+kuh8SZ@lists.linux.dev
X-Gm-Message-State: AB4q+uErYKctZ4c1XsmZAFBHDlfc1b3+l+gCUcfdFEQH7y5c1uMC0qRi
	/EDX3OetIKEfXe/Temlz3eBXmcOMNArwlrzhN/CUOoDHorvGjSTImgwU52j4wj2QcVszbKkHySq
	QLCAkbg7FQl081L/KDKdvZ74MmN41KWY=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c59ea804db0mr1334794966b.8.1798531945835; Tue, 29 Dec 2026
 00:12:25 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:12:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CDfiatZv0OqiPL9y9RSNmbikNdcpr0uA25YPTt5DVBg@mail.gmail.com>
X-Gm-Features: Aa3M54rhLtiXNMNE663eb9GZp0_FApYsAFCqQJswtnph0bStfnQExd7meRc1zs8
Message-ID: <CAKYAXd-CDfiatZv0OqiPL9y9RSNmbikNdcpr0uA25YPTt5DVBg@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in fsync
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:53=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
>
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
>
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
>
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=3Dwindows and errors=3Dremount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
>
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
>
> Use ntfs_index_iget() for index allocation attributes.
>
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during strea=
m fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
