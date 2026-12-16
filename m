Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379835;
	b=NRtoqezpGwFr+Et8L2HWipIN7zSDlQg0EUHCWUKrmdE1Y+IY0Kg+1ByJXp0WMY/i9PSa
	 ES+XtgpXCBwU+2tXKsc4TcaguyXBRGtuL3+Byezm5p9uzM0PIa+2Tppa1OO5KNq3yMjxi
	 HqyHS6btySjr+VRSKsTUq73gyMel7OMFiPSdGQNavCCIFnyp5VrxTKWU6v4TNrtZf3X2B
	 DxxMExSPB6z27UY4pqYQze1IuX2ozbxUnVjC/uPkXAsUV+vL9UKr/uQ/G6dh2RnN44UL5
	 gSg+yRvZFSPtb52iREHlD2iO8YyJ+ZvI8AzHbso440mtwhb4Dxh67nvoSCLG+5eJbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
	b=mXeSpKz5iG53YHtQcqoSgg6mfpKS+XLBY6sPnQrWvcs3prSkDE5AvQcz9QuoTPeBx18r
	 IMwKgEVmlxq17kxzKT/rbQWAu+86oNibKG86cYW6PRAc0vLHxcASYMWnvGx6Z3i1yL46x
	 ZpY4Keu9W3LQK3wtoNCh3g8c343HUdFXj35QESgM6B9DHMde4nBpiw/3sejPkK/w7/U1y
	 AQbiV8JWgHAxeLGswNJ04SeuATxlxfLrcZGNheMKtWqEVd9nTdAderdWvDJ898J0H/ctb
	 8UwYvnt6b/H6Z98aOfbta6Z+QY2QriBrlRDU/OdfYc/SxDkBYxDyxX6lAe5m0Ll8dkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0eCWxJo;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF6E606A31F
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 00:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0eCWxJo
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so10767325ad.2
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 16:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379834; x=1797984634; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=s0eCWxJo58RGGqassyvoxKqHw30ZOsKfzJIhbjVrrW+HMewkulDx+aEwtaD8UmapIH
         bOcOjT/yfe9UuqhLHjZPuP1cIQFk+hJk9cWwectFtdXUtX8DPHv3ACSdtE2UIgnuarzp
         cF1ZuxmagY/EZlAmZw++BtntbcbZK+dPYHiKzSmT51YuPGr3R4zDrqGgbN7cftw/otad
         isH6dHFSDhUMEmAuNxBsTxXY37M3ztyUZnwyPJdcaVwbHeiTsuJX9K7je5UZRtp3HdNM
         OCmxI9MC+SXny7YqCe6SN0CDXEJzjJvM7Ym3G0snS/ZwEOy1Bvqy54RaXP2XkbUVTXRz
         tWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379834; x=1797984634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=0aSuyP4guPC5ujVVZ74ClnQ88AQsVL0SmUwudPZN/elfSP2UdKlwdULt70bEAOFKhR
         f8WD7sEpuc70If4p4Ceix2ci0FFgPugx1L4uQJJukMBMyBchKwBDhrY6Y6LGTqv9AvP9
         gFHMfOh98r7yNLIxMzjzNjDpn9G8zkUCNlXlhmhcqSeyAvR1WfQ/SGDKA1IpngDaVM9m
         ZvgBOfntxfLrMFvC5+wuNgCzIspQD3e7HD5HHqL0vO6PkXYPqW9pb/U/MnLD/76CuUsJ
         ApY+OUh5AqhULF7vDDEHsRoI+eH4EMp76rGffbXdaCoufMpQHDBF3vRnDZVKeVuZMaEw
         6ISw==
X-Forwarded-Encrypted: i=1; AL+hErHgQoVsOUzFdU+TVc4puFgkZgG691Mh6Ta4cfHs/MPIcJHsdgJUrp8ApdOx2OcVMU8y/4Aq@lists.linux.dev
X-Gm-Message-State: AB4q+uFmN34BHrJ1WiBZRTPmlRcAgLhOIZBCGjJi5GsoBYHb0sgq2VxV
	eGzXSoBgENLNQ/Z9Sgg3ZLc7grbMfuZ6FTeYg+qwEzZ29lddZDzCgfAB
X-Gm-Gg: AZFdTZeg5J8jsgG4CSHxXqfrtMn67hhz+svezggCG01VhEEFivwsQjucVFHEfjpoK0G
	YvfQHjdU8dDqMjy2yrAGmhZ6aqrmgP3cKXZGSyIePgobkXXivpGY2dgGL105zToIZkkKGegciha
	xRnpZe4d3Myyqm4fcMr+mVKljpY1zM2/mq5yZgm7pPABcNFqBCVH0m873eGLwWgQqtPrh2aPL9V
	RFVV6yw/xjY/BzPcED7tZ0tlydhZUsYa5VmoO6w7PxaH6alQk74/EP43aCn336pg0C5+sYM2uaG
	qHI9gtUOxcg1YXh+iryPGNi861vl/vYiNhz9qyBk2YG3faa3DAiv3DtWwXeQbTsgamk6L8cxseJ
	q1Ee06aRf+gaNgnt9i6c86ILhsZPkBJfjZdYVo5OtT4n8lwtG1vCV/UxpJZt7Hwi7IvGR0MC0rD
	Nbfs1L9JrccXQ6R9JnBgusWWDpJuGrDtMoPHqR5xNG8Lax7TFWTNbWzIDB2jotpJaYWY20/shZt
	x3Kxl7EuudckkF03yTPPAis4+tD9VkFDD1RgWTnW3en96oy/rGQG4Uo9/XEd6FRHiP/X+qzV7vK
	6PBc3evwcKAw8b0kAXbFAlalQ8E29GFEtkPS3g7APyRqf6vV9nvdCjg/Jh4=
X-Received: by 2002:a17:902:ebc3:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f521276d5emr5300465ad.50.1797379834158;
        Tue, 15 Dec 2026 16:10:34 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9aebesm30225835ad.43.2026.12.15.16.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:10:33 -0800 (PST)
Date: Wed, 16 Dec 2026 09:10:29 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Forest Huang <foresthhys@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hongling Zeng <zenghongling@kylinos.cn>, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
Message-ID: <ayHW9a79lyGUtPbC@hyunchul-PC01>
References: <20261215162040.4109321-1-foresthhys@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>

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
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@kylinos.cn/
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Forest Huang <foresthhys@163.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
--
Thanks,
Hyunchul Lee
