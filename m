Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135449;
	b=ICmoNapphUagY6x8A7o3xxcsYopXfeYTEPDkNURaggfUNmf5ZIm6IAgJqa4I5uAjkU2S
	 jk8LbtkQJsDC9JS9pf1dVkcI4u6OXfByb9KDR4Ez0M7b1YML85dNxXTWIq8A2aRLGGQBC
	 gFsuFhsXVavJxbv9/ggHBUpdfj71auzSkkuUee6fOEdB+6YICIWMqFqrXXHwUjWHfuz35
	 IvZ+lZ5qqjlvTjc7uNDxBZJ62Er5pMrTBqe2ynKs89jB4G3BbR16nTDJ9wNnp3qNfFmI4
	 +SiJILPns8f07SUjakT4B+Rwjzd9MelYYgD0JN0/1CvSlp5h8yxVhPgxqLnZ/zr8DuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135449;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2esQWIBnUQWxM/nCoyQcNhd2utP2PT/iwAJrH7qpN/s=;
	b=tEIB9WjxMiP4IxFh8SRM4R+DiUZW9lItrx0HwJh/eJVaQ24kEAiase5ixZqjJZ0y10cT
	 xj/Hf9vLv7TMKEw8/BwFFqYtBuJ4GjjEj44JZrFplHC6k8wilItYvlZTfdMFyIRXVJV68
	 YECRvYwRsJlV7yvPtC7ZaT58SNkVPjQyzn3hgsyi3oUDc9luZrM30PKjHeWHKw2TKHJwB
	 M0uDrTCwnAX9L0gy/i6G4j4skHusFnyTpPQuDkug1RpKxDHEwWzt6dOTpfK2lRdPbRK1A
	 QH8/uRiM1ky1qavDO2/2dnvfp79vwR3CYJQJzhwd3i3UVBsgFKHfnsltOb8OZBBzmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1DADQH3;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1CE606A31D
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 04:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1DADQH3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=2esQWIBnUQWxM/nCoyQcNhd2utP2PT/iwAJrH7qpN/s=;
	b=H1DADQH3wDDgdfvj4L+Ha4yHZ8lIcdG6J5Kbn61dswhRZ2LjUzWwo7gE3RIM3h
	+P9AsSlo/SVVXFbKSVe3aqbV/NyhtH/3rK2XK5wIVCuG7nSLPt73O5TjQxrhlVuw
	TJKhu3W6X8wcC4eX3A+OxXrdR75Oxrd5a1MJc3LOLfwCE=
Message-ID: <dfb3bc63-9eb5-4da1-96f5-38253a2c9ab3@163.com>
Date: Sun, 13 Dec 2026 12:17:07 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
To: Richard Varone <rich.varone271@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261213025856.1980788-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDnP5BDHB5rzv7tLQ--.1242S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ww43CF1DWr17AFW3tw4ktFb_yoW7tFW3pr
	ZxGrnxtrZ7t3429as2vF4UZrya9a48Gw4UXr1UG348Ja1Fqr1fKr45tr1Yvry0yrZ5G34j
	qF4jg3y3ua98ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj-erUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QR6RWseHETgBAAA3b



在 2026/12/13 10:58, Richard Varone 写道:
> Commit 43d83fe1c083 ("ntfs: prevent modification of $Extend system
> metadata") calls ntfs_is_extended_system_file() for every user inode.
> Before, it only ran for a file without an unnamed $DATA attribute. The
> function returns -EIO when the link count in the MFT record differs from
> the number of $FILE_NAME attributes.
> 
> Windows volumes can hold files that fail this check. On one Windows 11
> system volume, 179 of 5,000 sampled files can no longer be opened. With
> errors=remount-ro the first one also turns the volume read-only:
> 
>    ntfs_is_extended_system_file(): Inode hard link count doesn't match number of name attributes. You should run chkdsk.
>    ntfs_read_locked_inode(): Failed with error code -5.  Marking corrupt inode 0x25 as bad.  Run chkdsk.
> 
> In the six failing records that were decoded, the count is too high: 3,
> 3, 4, 4, 7 and 9, with 2, 2, 2, 3, 4 and 4 names. The cause is not known,
> and it was not checked whether chkdsk corrects the count.
> 
> Accepting such a count as it is would not be safe. The count then never
> reaches zero, so deleting the last name does not free the clusters, and
> ntfs_check_unlinkable_dir() takes a non-empty directory for one that has
> another hard link and lets rmdir remove it. The driver had both problems
> before that change too.
> 
> When the count is too high and at least one name was found, use the number
> of names as the link count, in the in-memory MFT record and in i_nlink.
> ntfs3 corrects the count in a similar way. The record is the inode's
> private copy and is not marked dirty, so reading a file writes nothing,
> and the disk gets the new count when the record is next written for
> another reason. Still refuse a count that is too low, because unlink would
> free the record while a name points to it, and a record without a name.
> 
> One limit: if a directory entry exists whose name is missing from the MFT
> record, deleting the last name in the record now frees the data, and the
> leftover entry gives an error.
> 
> Tested in a virtual machine on small images made with mkfs.ntfs and edited
> to have wrong counts, with the driver built as a module for a 7.3.0
> kernel: open, unlink, rmdir, rename and link, names in extent records, DOS
> and WIN32 name pairs, a read-only mount, and free space after a delete.
> On the Windows volume above, used as a read-only backing file, all 5,000
> files open, and the 4,999 that Ubuntu's 7.3.0 driver can read have the same
> checksums. Not tested: sparse, xfstests, lockdep or KASAN kernels, memory
> failures, concurrent access and other architectures.
> 
> An AI assistant (Claude, in Claude Code) found the cause, wrote the
> patch, the tests and this text, and ran the tests.
> 
> Fixes: 43d83fe1c083 ("ntfs: prevent modification of $Extend system metadata")
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
> ---
>   fs/ntfs/inode.c | 25 +++++++++++++++++++++----
>   1 file changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028e..1d7de550e 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -592,6 +592,11 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
>    * search context @ctx and check if any of the names are in the $Extend system
>    * directory.
>    *
> + * Windows volumes can hold files with a link count above their number of
> + * names. Use the number of names found as the link count of such an inode, so
> + * that unlink and rmdir see when the last name goes. The record on disk keeps
> + * the old count until it is written for another reason.
> + *
>    * Return values:
>    *	   3: file is $ObjId in $Extend directory
>    *	   2: file is $Reparse in $Extend directory
> @@ -601,13 +606,19 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
>    */
>   static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
>   {
> -	int nr_links, err;
> +	struct ntfs_inode *ni;
> +	struct mft_record *m;
> +	int nr_links, nr_names = 0, err;
>   
>   	/* Restart search. */
>   	ntfs_attr_reinit_search_ctx(ctx);
>   
> +	/* The search can leave @ctx at an extent record, keep the base one. */
> +	ni = ctx->ntfs_ino;
> +	m = ctx->mrec;
> +
>   	/* Get number of hard links. */
> -	nr_links = le16_to_cpu(ctx->mrec->link_count);
> +	nr_links = le16_to_cpu(m->link_count);
>   
>   	/* Loop through all hard links. */
>   	while (!(err = ntfs_attr_lookup(AT_FILE_NAME, NULL, 0, 0, 0, NULL, 0,
> @@ -616,7 +627,7 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
>   		struct attr_record *attr = ctx->attr;
>   		u8 *p, *p2;
>   
> -		nr_links--;
> +		nr_names++;
>   		/*
>   		 * Maximum sanity checking as we are called on an inode that
>   		 * we suspect might be corrupt.
> @@ -672,11 +683,17 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
>   	}
>   	if (unlikely(err != -ENOENT))
>   		return err;
> -	if (unlikely(nr_links)) {
> +	if (unlikely(!nr_names || nr_links < nr_names)) {
>   		ntfs_error(ctx->ntfs_ino->vol->sb,
>   			"Inode hard link count doesn't match number of name attributes. You should run chkdsk.");
>   		return -EIO;
>   	}
> +	if (unlikely(nr_links > nr_names)) {
> +		ntfs_debug("Inode 0x%llx: correct link count from %d to %d.",
> +			   ni->mft_no, nr_links, nr_names);
> +		m->link_count = cpu_to_le16(nr_names);
> +		set_nlink(VFS_I(ni), nr_names);
> +	}
>   	return 0;	/* NO, it is not an extended system file. */
>   }
>   
> 
> base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534

Looks good to me,thanks.

Tested on d885b1f17f38 (lockdep, UBSAN, 4 KiB clusters) in a VM,
running your reproduce.sh.
Without the patch the two checks for a count that is too high fail
with -EIO and errors=remount-ro turns the volume read-only;
with it all three checks pass, and a count that is too low is still 
refused. 
  

  
  

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

