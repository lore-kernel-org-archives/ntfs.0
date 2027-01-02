Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891457;
	b=oCtLLi4/B+NbDDuriTe30kiT9awlXJOpG36lgcWsZRZpA6W3BmKl6g+Z1IaAe9gsFDXQ
	 UZyYkKODEFKM62Le7T+eGbne43YtiqvPAX0rXDprrZPCubd91EXD6ImdHYcYIn5r5J4ae
	 W5YYZpPJLTdR2twxSbBp1FhwXY2x7HUo8z9oFUluxaIBueqA3gafGMCoxgq0fnZZqRXdI
	 zE58BBV9h0eIpGVdSNabNNrR06xyEgUy2yCR7/2lkwS0ovZ+jPmpCx/Xmg+Izwit5gctY
	 a6EMZspB3BZ0o/xxeyiabPXRojVhf8BUOrtzEhrW8amoZ3Afrp41y4O93jkkcurl3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lxSfCKoFhMvHFfeMs7RQCTWjF0D2H7zcJotWAQDNDiQ=;
	b=Pmxyjz4o6Xuyrl2OCciV9+F3fmxPnifDkfbGz/hXfXsxkboByyxxzmN2E4aH/jUZnt78
	 eNLZwPEBJScjeJuB1TxkqGLfcSEemY4TGZ3HJqpjGFqo0EQWxje3J9v/AD1CiGF4HmHA9
	 Vnd042Lj+qPPFpKt2Ya8I7l7Zsaznn49NBytHn4JrgcEdh26btVZa7XZ7O8rlbY4nTPxO
	 zspOyH/VQl6w7x3HBn9nU1BsG2/mQYC3E4bwntyR8w1Y4S9Upiolfuysxj6eeqIQALqxk
	 QM8Jo5JP0/XkD+dLY5D1VPbkML8OZhMhHXsUtq/pPv+blFbY/5WTMqEz4O7rhyyS9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpEFDY2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F6A606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 12:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpEFDY2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1948E1F000CA;
	Sat,  2 Jan 2027 12:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891457;
	bh=lxSfCKoFhMvHFfeMs7RQCTWjF0D2H7zcJotWAQDNDiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpEFDY2eM257gBrHRDynh9dJsIYpyuiNLnv8zOP5B693qyNGIG0J8j1OoSrwwtj19
	 0nHfaXvAgH9rp1lFLjaYYt3h9R+LRNWLltRGaiye7r6kPtmA6emsVvKzulFdbYgidv
	 9lQI1SBR4lmCedKGwHmXm6GGa62TMAUDFyIrmX92V4BppTJyird0XbKNasBFVKnYb0
	 HFPRXUYh9e8fabRvOUvogwAZzMLyYI6K/4xpKQzZFvGckn+W+xsT0h88D2WzHuPHeo
	 0T0+IlkZah3fOwnmipVlqQCPDUJVNqTZjvIqoW7Q4pER1PTt0mWvUR+oLC+jEd4Fo/
	 Vxgl/CKlWXE5A==
Message-ID: <sashiko-outbox-295389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ntfs: return errors of the parent folder from
 fsync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102115019.3681656-4-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
 <20270102115019.3681656-4-rich.varone271@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:04:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: concurrent ntfs_index_writepages() can swallow EIO and
  advance splits
- [Medium] ntfs: removing I_SYNC causes O(N) synchronous MFT writes on
  concurrent fsync()
- [Medium] ntfs: concurrent fsync() race on single-consumer parent index
  error flags
--

commit d883f95052093effe2f899e94a723e6b67b6dcd3
Author: Richard Varone <rich.varone271@gmail.com>

ntfs: return errors of the parent folder from fsync()

This commit replaces write_inode_now(ia_vi, 1) with
filemap_write_and_wait(ia_vi->i_mapping) and propagates errors from
writing the parent directory's index and MFT record in ntfs_dir_fsync()
and ntfs_file_fsync().

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 6106ca727215e..dbb91280c9e46 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -1221,9 +1221,13 @@ static int ntfs_dir_fsync(struct file *filp, loff_=
t start, loff_t end,
>  			iput(parent_vi);
>  			continue;
>  		}
> -		write_inode_now(ia_vi, 1);
> +		err =3D filemap_write_and_wait(ia_vi->i_mapping);
> +		if (err && !ret)
> +			ret =3D err;
>  		iput(ia_vi);

[Severity: Medium]
Can concurrent fsync() callers now race in ntfs_index_writepages(),
discard an -EIO, and falsely advance dir->index_splits_done?

Replacing write_inode_now(ia_vi, 1) with
filemap_write_and_wait(ia_vi->i_mapping) here and in ntfs_file_fsync()
drops the I_SYNC serialization that writeback_single_inode() previously
provided.  When a directory has an uncompleted split
(dir->index_splits !=3D dir->index_splits_done), two concurrent callers can
now interleave in ntfs_index_writepages():

CPU0                                CPU1
ntfs_index_writepages()             ntfs_index_writepages()
  lock(&dir->mrec_lock)
  ntfs_write_split_records(dir)       lock(&dir->mrec_lock)  (blocks)
  iomap_writepages(wpc)
  unlock(&dir->mrec_lock)
  filemap_fdatawait_keep_errors()     (acquires dir->mrec_lock)
                                      ntfs_write_split_records(dir)
  <index BIO fails with -EIO;
   sets wb_err, leaves folio clean>
  err =3D -EIO
  lock(&dir->mrec_lock)  (blocks)
                                      errseq_check_and_advance(..., &since)
                                        <-- advances past -EIO, discards it
                                      iomap_writepages(wpc)  (nothing dirty)
                                      unlock(&dir->mrec_lock)
                                      filemap_fdatawait_keep_errors()
                                      err =3D errseq_check_and_advance() ->=
 0
                                      lock(&dir->mrec_lock)
                                      dir->index_splits_done =3D splits
                                        <-- falsely advances splits

Under the default ON_ERRORS_CONTINUE mount policy, CPU0's NVolSetErrors()
does not halt the volume, so dir->index_splits_done remains falsely
advanced and CPU1 returns 0 from ntfs_index_writepages().  Later writes
then take the unordered fast path, risking lost directory entries on power
loss.

[Severity: Medium]
Does dropping I_SYNC serialization here and in ntfs_file_fsync() also
amplify one directory index split into O(N) synchronous MFT writes under
concurrent fsync()?

While one caller runs ntfs_write_split_records(dir) inside
ntfs_index_writepages(), PAGECACHE_TAG_DIRTY remains set on ia_vi, so
other concurrent fsync() callers enter ntfs_index_writepages() and queue
on dir->mrec_lock.  When the first caller drops dir->mrec_lock to wait
for index block I/O before updating dir->index_splits_done, the next
waiter still sees splits !=3D dir->index_splits_done and repeats
ntfs_write_split_records(dir).

Because ntfs_write_split_records() unconditionally marks the base and
extent MFT records dirty and issues synchronous write_mft_record() disk
I/O while holding dir->mrec_lock and dir->extent_lock, each queued caller
repeats the full synchronous MFT write pass, stalling directory lookups,
creates, unlinks, and concurrent fsync() calls.

[Severity: Medium]
Can concurrent fsync() calls in the same directory still lose a parent
index writeback error because filemap_write_and_wait() consumes
single-consumer error flags?

filemap_write_and_wait(ia_vi->i_mapping) reports errors through
filemap_check_errors(), which clears AS_EIO and AS_ENOSPC with
test_and_clear_bit().  When two threads concurrently wait on the same
failing index block writeback in ntfs_dir_fsync() or ntfs_file_fsync(),
the first waiter clears the flag and returns the error while the second
sees 0 and can return success from fsync().

Sampling ia_vi->i_mapping->wb_err with errseq_sample() before starting
writeback and checking it with errseq_check() after waiting would report
the error to all concurrent waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102115019.3681=
656-1-rich.varone271@gmail.com?part=3D3
