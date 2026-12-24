Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078577;
	b=jWSA4SmmsQfiZcwKo+jKG7KE8pJ/T8nps27dlOGMp2095x3H92BhO5YfK75u70bo/PC2
	 FkTL9jV12NM2MPrZaUlAUV3ONj1F0k7dF2VY+KKwP9herVrbF3UtuZ8D01dFBKRVilHBP
	 k8D2r4LVc5+CeYyj+qjQ74PYu+Eiex55EerJdy/1Yoe/DWw8hqQmyhGDZjhK2VNH/PBlM
	 pMUeGEtzLOlt1Ky1EDf7Ae0E/H+MxhM7IyhqkAyAFe4NnGK/dhy/eMR0pDpcW9oZFqKSa
	 cOY3TXVhWbRJv2QvujtOR+I9knh1CJi3roKvsgmzwd3aqrVlMb0GZqi/xuwJ+GjSixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078577;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=fyom10J/o3CeWJ1aqTdddMsZj5aDGs32dyEYiXYptZk=;
	b=DhGVZig+dm9zNb1cZHd8oOnwU8zCBJzF+3gEOq3vJ0brKr7Nq7yHIjwhMgLck3huqlfz
	 p4jnYpg32q9fCZBxnnSxrTjV/8XKS2G9nIWgfDqA6fvVE/ElRy3c3Rb0e4yyORKbRr+B8
	 dQzoUE9lNGDNElHeQFTtN/hDBj8udqxL47ZhngR/Cpaw568KNTp83zwrxzXDCesbmAqI7
	 e7KmqelsIZlq8FKhvyAMQkTg6i/uLcfbFSpQlyqF2dQ6uhOia5HUydbwOXIhHHInjIwZy
	 A2xWk8LEAUgZZZy8Bj8QiblijGLbYsR0eMrghmRg8wCr45RhOc7uNKN5scoIFG5CxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8cDJl0q;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2951606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2951606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8cDJl0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=fyom10J/o3CeWJ1aqTdddMsZj5aDGs32dyEYiXYptZk=;
	b=R8cDJl0q1dQVE+O2PmgkqdRUiYAff6Q3S2xjWj97mZ7cXWVKxiwqgx2NGsCuuz
	+ZGXMhNAXC/I4YInC8mBUHZNJ9nKddTFvWMuO2QknRtEvhZWtwOzucC4DyJPbDHd
	oJDDryKeij2ax33/xGlefT6PDAXAvLxs+PV9wznnazz3k=
Received: from [IPV6:2409:8951:626:808:1275:8386:cc7d:4ff5] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n61ZgCxrSip2Qg--.26706S2;
	Thu, 24 Dec 2026 10:15:53 +0800 (CST)
Message-ID: <799357af-cca6-4666-892c-0c48eb317e4a@163.com>
Date: Thu, 24 Dec 2026 10:15:52 +0800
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
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3
 emptied
To: Richard Varone <rich.varone271@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev
References: <20261223073133.3473628-1-rich.varone271@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223073133.3473628-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n61ZgCxrSip2Qg--.26706S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xw1UWr1ftry3uw18uF15Jwb_yoWxCrW8pa
	93K393Kw1xZrykKwnrKw42gFySgrn5J34UJFn5t3srZr98Xw4xtF1rKFnY9F4vyrW8Jw4D
	AF4Du342g3sFvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UbIDcUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Rkc5mssgFnbPwAA3w



在 2026/12/23 15:31, Richard Varone 写道:
> Writing to an empty file and extending it with truncate() can both fail
> with EIO, if ntfs3 made the file empty. The kernel log then has "Corrupt
> mapping pairs array in non-resident attribute.". Reading such a file
> works, and so does deleting it. Deleting a named stream that ntfs3 made
> empty fails with EIO too.
> 
> When ntfs3 truncates a non-resident file to zero, it sets highest_vcn to
> -1 and all sizes to zero, but leaves the old mapping pairs in the
> attribute. It ignores them when it extends the file again.
> ntfs_mapping_pairs_decompress() accepts a highest_vcn of -1 only if the
> mapping pairs are empty too. Otherwise it decodes the old ones, finds more
> clusters than highest_vcn allows, and fails.
> 
> Treat the first extent of an attribute as empty if its highest_vcn is -1
> and its allocated, data and initialized sizes are all zero, and do not
> decode its mapping pairs. Their clusters are free and can belong to other
> files by now, so they must not get into the runlist. The mapping pairs are
> written anew when the attribute gets clusters again. If any of these sizes
> is not zero, the mapping pairs are still decoded, and fail as before if
> they do not match highest_vcn.
> 
> Windows 11 (build 26300) does not accept such a file either: opening it
> hangs, deleting it fails because the file is corrupted, and chkdsk /f
> deletes the attribute. ntfsck from the ntfsprogs-plus git tree reports it
> as "Empty $DATA still encodes cluster runs" and can repair it. This check
> is not in a release yet.
> 
> ntfs should still accept it. The attribute is empty, so there is no data
> that a write could damage. ntfs opens and reads the file without an error,
> so users only notice when a write fails. The file needs no repair first: a
> write removes the old mapping pairs, and ntfsck finds no error after a
> write or a delete. After a write, Windows 11 reads the right contents and
> chkdsk finds no error either (4 and 64 KiB clusters). A fix for ntfs3 has
> been posted, but it does not change files that are already on a volume.
> 
> Tested in QEMU on x86_64 with KASAN and lockdep, on files of one and of
> many runs and on named streams, with 4, 16 and 64 KiB clusters. Without the
> patch, writing and extending fail with EIO, and so does deleting a named
> stream. With it, all of this works, the contents are right after a new
> mount, and no cluster has two owners.
> 
> The problem was found by an AI assistant (Claude) that compared what ntfs
> and ntfs3 write. It also wrote the fix and this message.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
> ---
> Based on ntfs-next d2faffaa16da. It changes the same function as "ntfs:
> map all extents if the first one has a single cluster" v2, Message-ID
> <20261222114623.154272-1-rich.varone271@gmail.com>, which is reviewed but
> not applied yet. They apply in either order, and the tests of both pass
> with both.
> 
> The ntfs3 fix is "fs/ntfs3: drop the mapping pairs when a file loses all
> its clusters" v2, Message-ID <20261223-ntfs3-03-2-v2@snowrabbit.org>.
> 
> To reproduce: mount with ntfs3, write 32 KiB to a file, sync, truncate
> it to 0, unmount, mount with ntfs and append to the file. For a named
> stream, mount ntfs with streams_interface=windows, and touch the file
> itself, not the stream, after the truncate, or ntfs3 does not write the
> change to the disk.
> 
>   fs/ntfs/runlist.c | 22 ++++++++++++----------
>   1 file changed, 12 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 2399f4b08532..bc3ceab42336 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -805,6 +805,7 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
>   	u16 rlpos;		/* Current runlist position in units of struct runlist_elements. */
>   	u8 b;			/* Current byte offset in buf. */
>   	u64 lowest_vcn;		/* Raw on-disk lowest_vcn. */
> +	bool empty;		/* The attribute has no clusters. */
>   
>   #ifdef DEBUG
>   	/* Make sure attr exists and is non-resident. */
> @@ -833,19 +834,20 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
>   
>   	/*
>   	 * An empty mapping-pairs array is valid only for a zero-length
> -	 * attribute.
> +	 * attribute.  The array of such an attribute need not be empty: ntfs3
> +	 * leaves the old mapping pairs in place when it truncates a file to
> +	 * zero.  Ignore them, as their clusters can belong to other files by now.
>   	 */
> -	if (!*buf &&
> -	    (vcn ||
> -	     le64_to_cpu(attr->data.non_resident.highest_vcn) !=
> -		     (u64)(vcn - 1) ||
> -	     le64_to_cpu(attr->data.non_resident.allocated_size) ||
> -	     le64_to_cpu(attr->data.non_resident.data_size) ||
> -	     le64_to_cpu(attr->data.non_resident.initialized_size))) {
> +	empty = !vcn &&
> +		le64_to_cpu(attr->data.non_resident.highest_vcn) == (u64)-1 &&
> +		!attr->data.non_resident.allocated_size &&
> +		!attr->data.non_resident.data_size &&
> +		!attr->data.non_resident.initialized_size;
> +	if (!*buf && !empty) {
>   		ntfs_error(vol->sb, "Invalid empty mapping pairs array.");
>   		return ERR_PTR(-EIO);
>   	}
> -	if (!vcn && !*buf && old_runlist && old_runlist->rl) {
> +	if (empty && old_runlist && old_runlist->rl) {
>   		*new_rl_count = old_runlist->count;
>   		return old_runlist->rl;
>   	}
> @@ -863,7 +865,7 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
>   		rl->length = vcn;
>   		rlpos++;
>   	}
> -	while (buf < attr_end && *buf) {
> +	while (!empty && buf < attr_end && *buf) {
>   		/*
>   		 * Allocate more memory if needed, including space for the
>   		 * not-mapped and terminator elements. kvzalloc()
> 
> base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244

Hi Richard,
    Thanks for the patch.
    Tested on ac9b790b8ed2 (4 KiB and 64 KiB clusters, QEMU) against
ntfs-next, on images made by hand to match the shape ntfs3 leaves:
- Appending to such a file, extending it with truncate(), writing to
   and deleting such a named stream fail with EIO on ntfs-next and work
   with the patch.
- The clusters named by the old mapping pairs belonged to another
   file. They are neither handed out nor freed, so that file keeps its
   data.

    You already showed that Windows 11 reads the file after a write and
that chkdsk is clean then. Two cases are still open: after O_TRUNC,
which leaves the attribute resident, and after a named stream was
written or deleted. Could you test those on Windows?

    I think accepting is right: the attribute is empty, and refusing only
leaves a file that can be read but not written.

What do you think? Looking forward to your opinion.

Thanks,
Baolin.

