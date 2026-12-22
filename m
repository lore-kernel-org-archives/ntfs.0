Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954304;
	b=t5GbgJOCc/O0q3M+iJUvsKUUT22tcP2Gt35fOClKP8rHioJC0k64m9kuzYrRPnuEtxjp
	 2iGO+7rsQhEMyb/qftfSv3PG6YOWdWqoo+9rITkWx92sqB03GU+mGtE5vosg8/xCzjorx
	 5Okao2BpYF1alV3WKJEWeuWH2aCpGImlIv6/ktN+ZznhFGsYc8zzcKRVwjGi5uJApXON3
	 Q4By/1/nP96wslpNEoG39OmpcYxhiB/SQn35VRr8YCxxZdRMUgx+GxzD6KutAPtXbmVmg
	 ETD8J+eb4G6LQcbOcKURQwyFl2EOjS7ImN9dYPIrh2rY4SEVLDO9vb/CEAx63PZgMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954304;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=W2RDYKdBMgqbKhjuNYvIOOA6F+K6x00i0sHM5M+AxbU=;
	b=1LfYXBaFYxrfz239q6YvmPsy+61/LCKKoECEkrgp9Ws2JHtLW4jkguZ689iB6MliQ/Dn
	 D3B+XezI+LfMxXn0BdTEqiKx8MfmfUv+0QZGxyn+rUfjel6lKcdHeGPxqSogtqhqRYppX
	 O7dfxpw5QWZO+swRicOx7mEKgggDVrQE5osM3pRsf9JCtqNxG058MOEuRudjpWwkVsdpf
	 hW7ljatjfb73Ch4jCwHvkH3kEOQwKSw3gGvFI1R9qNHkL2nU4uIHNaE7HZo0W4I4VRitr
	 7tnmhW6UUrlJFVU93TlwuBHfBlVMsocYujcfWik/o0B7tISBwi4CPg5EkE5NtDWKkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="VxXfKh/p";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A452606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 15:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A452606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VxXfKh/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=W2RDYKdBMgqbKhjuNYvIOOA6F+K6x00i0sHM5M+AxbU=;
	b=VxXfKh/p1T6TjmaVqkCE/7t3OijJrFZuokSrLaseaEEidudU0GD5o6F/kt4mOr
	qvJ3ay4FArsJzYk7MFLiqFE1B+cpPHjN3opwf96NBlKwoAcIj9j2hzlb+hEj6PN5
	rVBgGR68cMHvC5HQae4yy/kovTJNxrY0Tq7AmkU1ZuvNE=
Received: from [IPV6:2409:8951:626:808:12c7:f917:a010:ca65] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDX_5Tvmipro5GYQw--.64208S2;
	Tue, 22 Dec 2026 23:44:48 +0800 (CST)
Message-ID: <5cfb100b-072c-4e87-b347-d9dbf6755206@163.com>
Date: Tue, 22 Dec 2026 23:44:47 +0800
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
Subject: Re: [PATCH] ntfs: write back the old mapping pairs when attribute
 expansion fails
To: Kyungjae Lee <holyting07@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261222123928.3102831-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261222123928.3102831-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDX_5Tvmipro5GYQw--.64208S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr43tw1xJF45WF1DZr4xZwb_yoW7uryfpF
	Z8Jr9xtw4qqr12vrs29w4jq3W8Wws5C34UAr1xtwnFkas093ZaqrWfKa4FgF4jyr1rJwsr
	JF4UuasrWrZ0vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hBIE2sqmvC2EQAA3t



在 2026/12/22 20:39, Kyungjae Lee 写道:
> When updating the mapping pairs for the new size fails,
> ntfs_non_resident_attr_expand() frees the new clusters, truncates the
> runlist and restores the old mapping pairs with
> __ntfs_attr_update_mapping_pairs(ni, 0, ni, true). The update fails with
> -ENOSPC on a full volume, for example when no MFT record is left for a
> new attribute extent.
> 
> With defer_attrlist set, __ntfs_attr_update_mapping_pairs() returns
> -ENOSPC for an attribute of an inode that has an attribute list, but only
> after ntfs_attr_update_meta() has changed the attribute record. If the
> failed update had made the attribute sparse, the restore clears the
> sparse flag and moves name_offset and mapping_pairs_offset back by 8
> bytes, then returns without writing the mapping pairs.
> mapping_pairs_offset is left pointing at stale bytes, which are decoded
> as runs the next time the attribute is read from disk, so the attribute
> can claim clusters that belong to other files. If the attribute did not
> become sparse, the record keeps the mapping pairs that the failed update
> wrote.
> 
> defer_attrlist was added while this restore ran under the read side of
> the runlist lock. Since commit 768c6f5fab58 ("ntfs: hold the runlist
> lock while expanding a non-resident attribute") the rollback holds the
> runlist lock for writing, and ntfs_attr_map_cluster() restores its
> mapping pairs with ntfs_attr_update_mapping_pairs_locked() under that
> lock. Do the same here, so the old mapping pairs are written back in
> full, and mark the volume as having errors if the restore still fails.
> The deferred check skips an $ATTRIBUTE_LIST attribute, and with
> locked_ni == ni an update that would have to grow it returns -ENOSPC
> either way, so its restore works as before.
> 
> The problem was found with an AI assistant using a fuzzing harness, and
> the fix and this changelog were written with the same assistant. Tested
> under QEMU on x86_64 with KASAN and lockdep: with the change, the
> reproducer and an ENOSPC stress run of writes, truncation, allocating
> fallocate and named-stream writes leave no cross-linked clusters and no
> invalid mapping pairs.
> 
> Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
> the same at d2faffaa16da. It also applies to v7.4 and to 7.3.4 and
> later 7.3.y releases with offsets. 7.3.0-7.3.3 and 7.2.8-7.2.15 run
> this restore under the read side of the runlist lock and need
> 768c6f5fab58 first (in 7.3.4 as bebc7db05867), which does not apply
> cleanly to 7.2.15. I can send a backport.
> 
> It changes the same lines as "ntfs: report attribute resize and
> relocation recovery failures" (v7 15/31) on the list. "ntfs: keep the
> allocation of a named stream on the stream inode" (v13 15/22) and "ntfs:
> update the in-memory sizes under the size lock" (v13 3/6) change the
> lines right after it. I can rebase on any of them.
> 
> After this change no caller passes defer_attrlist = true; the parameter
> and its branches can be removed in a follow-up.
> 
> Tested on x86_64 with KASAN, lockdep and DEBUG_LIST:
>   - with the reproducer, the attribute is written back with its old
>     mapping pairs, the file reads back its own data after a remount, and
>     an offline check of the volume finds no cross-linked clusters and no
>     invalid mapping pairs;
>   - an ENOSPC stress run (buffered, direct and mmap writes, truncation,
>     allocating fallocate, named-stream writes, xattrs, links and renames)
>     on volumes with 4K and 512-byte clusters: no cross-linked clusters,
>     no invalid mapping pairs, no lockdep or KASAN reports.
> checkpatch.pl --strict reports only the Assisted-by line and the
> existing NVolSetErrors() name; a W=1 build of fs/ntfs/attrib.o gives no
> warnings.
> A reproducer will be sent privately to the maintainers.
> 
>   fs/ntfs/attrib.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc78..3b1cf1e98808 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4991,9 +4991,16 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
>   		ni->runlist.rl = NULL;
>   		ntfs_error(sb, "Couldn't truncate runlist. Rollback failed");
>   	} else {
> -		/* Restore mapping pairs. */
> -		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
> +		/*
> +		 * Restore mapping pairs.  Do not defer the attribute list
> +		 * update: a deferred update can give up after the attribute
> +		 * header was rewritten, which leaves mapping_pairs_offset
> +		 * pointing at bytes that are not mapping pairs.
> +		 */
> +		if (ntfs_attr_update_mapping_pairs_locked(ni, 0, ni)) {
>   			ntfs_error(sb, "Failed to restore old mapping pairs");
> +			NVolSetErrors(vol);
> +		}
>   
>   		if (NInoSparse(ni) || NInoCompressed(ni)) {
>   			ni->itype.compressed.size =  org_compressed_size;
> base-commit: 2b1076d090983d56320f6054f2b6c2141997429a

Hi Kyungjae,
    Thanks for the patch.
    Looks good to me, thanks.
    Tested with fail-nth at every allocation of a ftruncate() and an 
fallocate() that grow a file whose $DATA continues in an attribute list:
on ntfs-next 3 of the failed ftruncate()s and 3 of the failed
fallocate()s leave a file that cannot be read after a remount,
and the kernel logs "Failed to restore old mapping pairs";
with the patch all of them read back their old data.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

