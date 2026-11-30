Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045596;
	b=5NPuEflFVghfrS9XqJrIPhLlDXzJ/h0xcl2UVFvTpEcT+RcPvFacQ+w7qn4/UVrnSZNE
	 +QzHXsDU3vg9hEKym2x5TbJ++leQ9crphOFBi/058+GTQp/U1uDKD/Z1EiVP0h+lqJNz4
	 rGbdWPP2AaJBTn0SdDZiN0Zm/aL5j+YnUWSx4QfsuN/p9nbDe4chy3qWDd0/Xs0fAN0of
	 MPUoTV+Ur5gbXV80ccXQhLpsRRG2jFct5oXpXtGGCWkQOtO0/JOeH9jflCaqBO/htQeFX
	 56lh2D+J2XB2G4aAEJEijy0NMkWWdxksgK4RZcxO/YPXvu1laDB4Q9ICjfMrc/XVB0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045596;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=OsScrFjDVG840na0Uoee9rHPQnXDpv4pmTF/jzMnho3mi8YJzugjI6ndAtFmr6AxIqWS
	 X2kE5YtlAtxnN2E3/F3CNO8fJk78GGXg3RkceXxXMErLvt9Gcwhe8r5qkTTh1OADOK2Id
	 ftTbrMqI8NDt3uGuVUcUpW0H6QL6TRwdwWsK8D6frgAcjfWfODgem1yJwBgL9do4H4GuD
	 E9pQoLJoc/0EVNrRJRRw/Z6MADwZML6Mr4pzl/QC5iGxpzwA3MXlXxXGdQLzAA6HpbGIJ
	 Q5Nw+Of/k1Y7dHx04S8VY977Fe02vPgJj0Eu2+30WFWJQncFf+M4OGks/wIrzMtl4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD83606A32C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 13:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD83606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796045595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=VV38tueDX7PtMiCVcPdAN9+bbA68mpLxyISQ6iHLcsGcoAwRHKwV2X8eYFvKpMSglp3uX4
	L3U8zTljJwD/JGwlUve3ohkpgbWT9U2eRqztozDs9g+BsYm0YZCko09eJ8Mh5kqSR88cHH
	yOnhAutoQ0NYBYcocT1j6B3FtBJZcCQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-1LnpfICgO3uVobxkTslwSg-1; Mon, 30 Nov 2026 13:33:13 +0000
X-MC-Unique: 1LnpfICgO3uVobxkTslwSg-1
X-Mimecast-MFC-AGG-ID: 1LnpfICgO3uVobxkTslwSg_1796045592
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a17741243eso22071015e9.0
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 05:33:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045592; x=1796650392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=gvXHof1Z9cMXOGfye+Ce7a6l+DVHp4mUOF534BNJlygKr8EjZ1Uxjbr2u4amwXMOf1
         M9Dd8acZ8K0ugbuAIWj1V5nh//YH8aYJMmNndVupcqEqgjwH5Ec0VpgqIJH7W9p30ftE
         h4XnbR/Myhm3BzYj9UBvPvqOMALwwRC1H5Jq0aeTO6Kbcf33Nfnr7VPuWe5iOCEVBi37
         eNEtaAor/fN43mR84ozXdhyEpjBtGOXGOH5q0i3WIQtAgKbfCTu3pnbPDkwbM9CSeaNx
         NVPYshES5p2EKtZKH+Jju9y7tLUY+ww1yel7w3m7/EoR+4ZgRK2sZOYOdClsCnQojtyR
         uv/g==
X-Forwarded-Encrypted: i=1; AL+hErH2TTJfVpdW08zV2sZ63N+2CN4v+1XXANhzN4y7HAUiGedvBFqFviNux90B8cZRCPByy+ol@lists.linux.dev
X-Gm-Message-State: APuU4Z9DZllndRkQgFRF+bq+CR7AZVzFu3aDAaanCQkZ2efj6hKds/1U
	OXE+ZP/FskPJgavgtWv0k6qYA3EjvCqPSG9NPKKbH9/Cm5I65M4eN/u7a+3CnRSzsafoW3Xcd1E
	4hi9KH+MygapO3kVe00TnM9KHiiAkO+rzVZh2q3kO6d5a3R71jZ+WSA==
X-Gm-Gg: AZFdTZcd3xCZagZOvMIedtlVCnql7Ln5vHGYsBXzcxdjl7r32V3BcEjVr+KTqCaaKbJ
	x3xbQFzKx8wt0a+N/ki+Cfw60fn/ss/vDjefnBGU3NO+0eI/KJ+5BpammcSbyQXjRTc/TS2UMXS
	1I4ePjC3Idm3SG5aEphbW6v1C8ExrWF+IQelz4eKzIgqHRWJvh81qxBkizv055uDlMldfWHVUO8
	eWB8tx+EmMmFscYc7GwfrAafZ4qcCpDgGW4q9e1Q0j0FTgWQkugQpeHoe+LBoXgc9OoSfqwfRk6
	Qvgpn80A/XkPoxFmPkvkdCrxW0lOz4As2C3gT9m9b1eQTlh77TOQu8axaza4rX6AEJPn5olH6VO
	ihb1YgdUJpTT23T0kpwB5ZPXPbTU8WCCtOlTm7c++w0Cg5HX7M1zwNKjVUeDqHS/g1wAdKengmJ
	fG7KiMjEc=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400418025e9.25.1796045591878;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400417325e9.25.1796045591291;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
Received: from aalbersh-thinkpadx1carbongen13.rmtcz.csb ([217.30.74.39])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm562658145e9.0.2026.11.30.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:33:09 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:08 +0100
From: Andrey Albershteyn <aalbersh@redhat.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, 
	Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
Message-ID: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261129024233.2361718-6-koray.fra@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ZvO7JOB4F6oNGSoszLvOglGbZtX_ba5EFpckiJdOVg0_1796045592
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 2026-11-29 03:42:33, koraynilay wrote:
> Add documentation for the fileattr API.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  include/uapi/linux/fs.h                |  28 +-
>  4 files changed, 568 insertions(+), 10 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
> 
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/filesystems/fileattr.rst
> new file mode 100644
> index 000000000000..9e3515dc4517
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,530 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +============
> +Fileattr API
> +============
> +
> +Overview
> +========
> +
> +The fileattr API provides a modern way (instead of the older
> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query and modify inode
> +flags (like immutable and append-only).

Note, there're man-pages for file_getattr()/file_setattr() merged
for a next release [1] and [2]. The `struct file_attr` man page is
already merged in 6.20 [3].

I think it worth referencing these and maybe focus this doc more on
internals?

1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=f73700438c6cdbe80a28619dbc3f41708e339247
2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=e5a0a8c70331002298f070920e18ee0ffbcdad32
3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

-- 
- Andrey
