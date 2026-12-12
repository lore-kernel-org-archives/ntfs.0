Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=bmfnipKZh0ssAd5L3u/hXE6qflzTWRgfCPqFfMNM/Fyo/BGJp3EsI2vRWlH5AS2kcMDE
	 je0J/8MItOhyYZ4WF4SDG0nUV0D3iOeqYSuCH353hCu8m1nLNClraTa5+UbCtA2EBWdoB
	 UmijWlctPDh+pZQjQITBgD/2f5H7gbiui3v3VEtbNXhrommv74Sei+9kJrF+96L3K4qfB
	 dt+nNFNVWRyCIsxWd6aVxSvI4bdEIN5CnbGbKCftDsXkOtDLN73Fuh8fzxjtM0walQEIz
	 W5/+K2z8wfq2K+JitBh+N8kBIAItCMPaiERbaxaU2K6tmJ4G51a6hX0dqthahCrviqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=m9h5MZSUfmqS+IVxR4n9ZgI5pci66XkMUUpnT05BSk2m39v60flKa2q2uw3x0d5awoFu
	 ncEfDKjkmvHrmKKhox0BNr6p+DNyzXv2SECca/4mym1PBwZK7FYY7Sqzfx4pY1hmE3luu
	 u+yoaQINzCmvORi5nkeRAtdZrSpdqNwLWy1zYfHSFy2FtliA/L6Ajv28HNNHF+Dhv0UD9
	 8eBqRqp5DsVmXDe+DmVSaei3asEchZPLT+gLziaqTjEOuLZe9DclOLH/a20a8OHWW5s3m
	 zku5myMRiPvFDWhJDfUrI/mNL04eLoSbqRAzGH1GI7aPxfMQS1ZyYHJgCb/Ap+LyvMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4YXpWuD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0059606A32D
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0059606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4YXpWuD
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2201483a12.0
        for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=XpDc8bu5u3p2jKaUgOZsTNb3gOnTlRRXDZgjySCjE3rKJfLXmxPxvY+1W3IRkGcOso
         8XxZFSLau15yvsBb7SvHS0jGP8EdBJOq8sxwRdW1Ms0K6I/7WCefWY+THhjvD7GUbSzc
         pQwfP9Xv7t3u2Lxg9j5+ruN5y8Hi1XjWT5ABufN3iN9lsxYxKjVcELy5A1Gxa5kMQ19I
         ELkjEVXutdaLo7nuB/7+zWGP6OMkeFUiimyTUM2OsLVg3Ouk1b5r4G2dLCnx/8A26HVu
         ZTbvvm273xNTEzpyFhCbwZZHhTIRJOa+L/4oKLjqh4cZGUoXlobwMgG0n9BHtQ3uO01f
         ysHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=9+++rF50ZOyK1CQJHYaG7tQCwK/EtjVXejCeEP6On6s=;
        b=SivbJsslGhK6GBNXCeLKDtVVNpytUjPfMTQNQ5xZ9sOzOu0odpaZ3XHT6xmGY4claV
         BEzSsbsqdOmClMWxbloS0gNuZo3M/YJR1GS2mSid3BFWX2A+52RSnQn6c+8uwK8+b9/6
         zKzus3ZNIiOqZo2Rn8WmeZMkRlm+dK7oMqKa3YYZ70fUIqbwgOMtKasVk8drLg0CLOF8
         VkZxOYEyPsQaG5U7wbnJ4/G6Wd6QZLimqJOjL3SUwjdBZFU1jk2GXvKAyaNARaDoMMuq
         NZW2/X8w1g4mN+L1vAHV3Feuz/VoANJHkv5tglsjAGwgv+MwoPgtyS4O4kq73gOxlzGP
         NDwg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=Z4YXpWuDMkiduxlGbi57/qAoPCGEoCyh1PF5hI+y7P84x7vfo/5HVqZK3A2FnsQ5e4
         728/u++v1PPgzZPpIO4YsbGumcrCGMFuiPaBL4DCViocd6B3O+fmNq5jiOaQ1cm/BOhM
         nBrcaegbPLGa0l1KYwQt2oaOZS8TLODs9KqC1IMyuCpOF7y1hORhcdBDwngVWeDQT0IE
         fsAf9s/KsKE0nmqVNXAtmws1p+bzRXZbXVOoYbJKuqFid6HFKAVFZieIS8+Nkyx1Ku3K
         o5bXiTGSGaHxjSYaEJwFb4xp8mWhmwxPSissj+cadyF0PzOt5Iar8KFjfCOnSafFSJs1
         Nd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=FYik4FgdWOvK8Dgk6p5vtj2ox5l1hUolxMAxulL2/sf5g9IfxBRi35R8J9aYzI9wVk
         yIFidSBhm9nee4L3LEb1dqdPd079E2HjaaZbV4o1b7ojxMgHKDSmLFDHyzbVODj/E3n9
         1nPo5XZKtyMQZjf1sUGjK/fYJwVZD9F4E4ZPlw/FV0AIXaZCJVAjvnObEw02NpRg6C9o
         xVOpsDFGF3m0RNUCkiycQ/y45XnSDFXJyWxwY8fVpEjBtxo5/Hue7LmQZGxsSdsz0cCe
         ZzS9txEyfxpjw3YSxQxoMpX7igXO+ySk5jocqDYAlLkVnqmbgEkUOKo2nYyOOUlFn7RM
         LtqA==
X-Forwarded-Encrypted: i=1; AL+hErGjBQ6tQ+jpTVDXC5i+eLwbBfJMXaDWHM6dbpMvdDcIAqJXMjZJ/1KWxgUD4IgE4aRveReS@lists.linux.dev
X-Gm-Message-State: AB4q+uHHO1pgOUklXD/Q6Ph5xjhLNuCkr3OA1X1tEo3xReBb11FddZWB
	PnWGvpkA9ugxY9Ndff5seaOaDoEOlPEJsqn6tx2D1S16lcV8Y68t9mjziDyRqZgWV5HNs7w7jmV
	r3/4tMXmITS5XkkbB1IqrSDyqDCEEpJY=
X-Gm-Gg: AZFdTZdh+OVHvV+Jy6eeeAVBD6S/xjiZ9Jt9kcvyAz141YenT+LVsnz7oeo8CzM0sIb
	TSSvb87RDqfGnDwlN5D7LmOtSq+Z3tCg3IG+QGIJO+qSFxwJpyNI6YiV6Qcd8PSBYsUDF5m8/Wo
	Fzw5COhcDzLMChgOtPTfxHazmEhaeTAUsnXQjKpqcm9QLadT7igVegD3b/inv6uZrDH9IX96vLp
	3hPBrl5KUSgmVhCSePLGmfD1SyGxhkZA30UfpU5laLAP7lm4vp4RkU+JMQLGhuJbje3z3O9BhV2
	7MlOWLSmL3JeITnvcwjgxwxpXR7sY5x7Afi6KJ2tzgEQybtZOWPchnOXbWdnYssIuZnVQj1RPyv
	3L3MdEfmCopcQV2TYz/CFS8bGAgJ1pREZs9ZzNTXWg/mLrUzc6E7kKutz2k4xWcZ3kIx7Lw==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
