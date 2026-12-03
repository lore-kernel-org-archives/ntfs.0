Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299181;
	b=OzinnBxeZA4pwTu62WIHuGV9sCDi+K/el7J7Ba8mOz5M/RIcM/umvvDbk608JloHH4Gs
	 bXyzoeXE9ksDtwH1JkCEVlSMRb1ABmOm1tJfhmlS3REHuD6pYonU+LK0VovxuPT2tE0vG
	 jG1YQ0hhFMccd4HSe97SLd5XBQrL2g9j9TDnxA9vMsm+9rTUWTAe1e1DEhTHwDQ9SgrrI
	 HG8xWRZIjEgsxrMIvH21k4X2OhXDDz8E69w64AB/jl3gAYArcMc0a2Xh1jM5UpAqIJ6wK
	 V0zG6D2wSIwL4nVdhnbZx0pF90+cYFtEvGGUmGS3KUI/bdTw+Bb5K4EaiUqALjbWFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299181;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k43GzZMyc52pjtG7jkv+wTKKaVci2xy+DwP2XPsBYI8=;
	b=LtmCNFxfE6RCyKuF+Df1aVCtcEdNiChCk6EGDRVolexw4oBSN5lgWvO8jCFlOrOOmfgR
	 mmUQKojqZYSZ8Slvp8pjkgoAf5KFhYxhUiBWTMJwbeX3W/Yof1+zg/hc0773e3yVjkplf
	 lTEGTLAliN7bss8KtCjBIl2zsmDQdAbv6FRTUNEV+elUpAQ3YcS1SUK41pg7gBXPvpBjE
	 /UD01mSbbxB3Cw5vqKyYTZycMZwdCM8vULFBR5KJCnW0RbSmXKT9xjb0/DEAcyviuKN4h
	 D8hwjpzzlwr/qa58HDXSwYpMY2mU7N0Usksgcjr/ngsUdTdeA4ZiP1wRIKkaDZ2zdXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEOJdvhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DD5606A32D
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 11:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEOJdvhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB24C1F00899
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 11:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299180;
	bh=k43GzZMyc52pjtG7jkv+wTKKaVci2xy+DwP2XPsBYI8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PEOJdvhQuudWpuirbkktdKpu/YT7XOKuqCudoM2NJuoz6JaMnZww3WNlMpClClnn7
	 I9oap5in/zpsXAjeIwipkjds6QGXJRh+2d8XTaXVsoSk6xJSbzLUH0C6HPDkcPpsAi
	 NHXrWc/XqNRkxarjpDwRM74clEo2PbG28m/h1Lkf51jRjr7xp1n/Q/y1LMZOHu8prm
	 MlP9AKcpVAGjEznsLPAMGOja3hhRA+IHjMvk2uWz6BfcMnCvm5EC8E+5gMd0gI2h86
	 VYQfPupFp1TWSmNFIdxnBunRE4f1EiR8CCyf5LWGqQ8XsbakzPVzp7bgjTXcME9JAq
	 m+5e+fNdBcR2w==
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67921b515a7so14406446d50.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 03:59:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGulDl/51V2ZeAdaFm/9U3SH6sER3/0lEfC+/lIwggNG6t5Y+72J9HQhqx53lHrqDI7TVwn@lists.linux.dev
X-Gm-Message-State: APuU4Z8ffIlxozlUGpbBQQzNl8q7Wgz5SFjWWV12nL6rM5Ff7S+GT9Z0
	Spjxg2bpbdEwHue19QkyVyWDwkD/SImlKphBOJdjTDLG/j85yxSZx4WVrIbMh8DoG6KNGRkLGDV
	VKHuC4guxQv4RlDGQ7vH7BWIewSKd0VA=
X-Received: by 2002:a05:690e:169f:b0:67c:1da0:6bd5 with SMTP id
 956f58d0204a3-67df42bcd33mr22831416d50.13.1796299180119; Thu, 03 Dec 2026
 03:59:40 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201125126.1651071-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261201125126.1651071-1-zhanxusheng1024@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 20:59:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_dMqW4_E3-NjeRgQKVZVn46=WRhYL=EGQjPWijyD3S_Q@mail.gmail.com>
X-Gm-Features: Aa3M54r0l-Gleds-hhNCBEjsA3S7C7UBwpcZma6bKAy2vG8saOUqhqudX2yCSq8
Message-ID: <CAKYAXd_dMqW4_E3-NjeRgQKVZVn46=WRhYL=EGQjPWijyD3S_Q@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: zero up to a page that a shared mapping makes writable
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ernest.borowski.git@proton.me, 
	ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, zhanxusheng@xiaomi.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:51=E2=80=AFPM Zhan Xusheng <zhanxusheng1024@gmail.=
com> wrote:
>
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
>
> A page fault that makes a page of a shared mapping writable moves the
> initialized size to the end of that page.  If the page starts past the
> initialized size, nothing zeroes the range in between, and the
> allocated tail of the cluster holding the old initialized size becomes
> readable with whatever the disk held before.  This needs clusters larger
> than a page.
>
> For example, with 64K clusters, write 4K to a new file, map it 4M
> MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
> through the mapping.  After msync() and a remount, [4K, 64K) reads back
> the old contents of the cluster.
>
> Zero the gap with ntfs_extend_initialized_size() before the fault takes
> the invalidate lock, as a write past the initialized size does.  A
> truncate can shrink the file between the fault and the zeroing, so have
> ntfs_extend_initialized_size() check the file size under that lock, or
> the initialized size ends up past the end of the file.
>
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Cc: stable@vger.kernel.org
> ---
> v2: check the file size under the invalidate lock, as a truncate
> between the fault and the zeroing left the initialized size past the
> end of the file (Baolin).  The check is in
> ntfs_extend_initialized_size(), so it also covers
> ntfs_file_mmap_prepare(), which reads the file size without the lock as
> well; that path is not tested.
>
> v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@=
gmail.com/
>
> Tested in a VM on ntfs-next 329758f9d73b, with all free space filled
> with a known pattern first.  The example above, bytes of old data in
> [0, 64K) after remount:
>
>                    ntfs-next  v2
>   4K clusters      0          0
>   64K clusters     61440      0
>
> With a test-only msleep() before the zeroing, the store at 2M waiting
> there and the file shrunk to 64K meanwhile, the store gets SIGBUS in
> both versions.  After remount, v1 leaves "initialized size 2097152,
> data size 65536" and the inode cannot be read; v2 leaves 65536 for
> both.
>
> Shared mappings made writable with mprotect(), the killed and stalled
> writer cases, fsx (buffered and O_DIRECT), insert/collapse range and
> the partial O_DIRECT cases give the same results with and without the
> patch.  No lockdep or KASAN reports.
>
>  fs/ntfs/file.c  | 15 +++++++++++++++
>  fs/ntfs/inode.c |  9 +++++++--
>  2 files changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 31ff35176e05..213a867dd2a4 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct =
vm_fault *vmf)
>         struct inode *inode =3D file_inode(vmf->vma->vm_file);
>         struct address_space *mapping =3D inode->i_mapping;
>         bool stream =3D ntfs_inode_is_named_stream(NTFS_I(inode));
> +       loff_t pos;
>         int err;
>         vm_fault_t ret;
>
> @@ -1195,6 +1196,20 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct=
 vm_fault *vmf)
>                 file_update_time(vmf->vma->vm_file);
>         }
>
> +       /*
> +        * Making the page writable moves the initialized size up to its =
end.
> +        * If the page starts past the initialized size, zero what lies b=
etween
> +        * first, as a write there would, or the tail of the last initial=
ized
> +        * cluster becomes readable with whatever the disk held.
> +        */
> +       pos =3D (loff_t)vmf->pgoff << PAGE_SHIFT;
> +       if (NInoNonResident(NTFS_I(inode)) &&
> +           pos > NTFS_I(inode)->initialized_size) {
> +               err =3D ntfs_extend_initialized_size(inode, pos, pos);
> +               if (err)
> +                       goto out_error;
> +       }
Can this race with an O_DIRECT read? iomap_zero_range() zeroes the gap
in the page cache. __ntfs_extend_initialized_size() then advances
initialized_size before those zeroes have been written back. The
direct read holds i_rwsem shared, and this fault uses invalidate_lock.
The read can therefore complete its kiocb_write_and_wait() check
before the gap is dirtied, then see the new initialized_size at iomap
lookup time. That can map the still unwritten gap as IOMAP_MAPPED and
return stale disk contents.

And please check Sashiko's review comments:
https://sashiko.dev/#/patchset/20261201125126.1651071-1-zhanxusheng1024%40g=
mail.com
Thanks.
