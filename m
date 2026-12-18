Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38106606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 15:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkFcD6PE;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BsIcEdTf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BNr9Zs39v7MykjttJozyDZ5g9LPgS33JrGNbMU5enew=; b=IkFcD6PER1/Fxe
	FqmtjtdacXgrDOYwM+Yu06R2pC807z0dm6+NkoZkL+8dP4L+0Z9XXpJT0EwxwaSVuUxeZqUWjRMvt
	pByLI/nAnmCITdPxKMtAPwjZBGIIgJu+pU0chzvwzGbjmkW6seNYBrDztkl8w0QGL5k+v0seFnXHD
	qZeEMXtZ1QHafnV8eUAhGNINCtnDcKYc7Kn8LYg7MhMEVi5gdh1H8/Z3RoR/vjxo9B2nKrTL4I1gB
	CaY+KFcVyCzMekxnFmkAfpUbuRXsJmycLa5hxTphZ8HsMcIuVD/3IH+HsxYfYWaq6y2PoQGfB6GMG
	uNCp9ZHfdhjTE+w24sEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaJI-000000030q2-3a77;
	Fri, 18 Dec 2026 15:55:56 +0000
Received: from smtprelay0013.hostedemail.com ([216.40.44.13] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaJG-000000030pR-1d0d;
	Fri, 18 Dec 2026 15:55:55 +0000
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D5CDF1C4213;
	Fri, 18 Dec 2026 15:55:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 70F9B2002D;
	Fri, 18 Dec 2026 15:55:49 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:55:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Torra Sowmya" <sowmyatorra@gmail.com>,
 linux-trace-kernel@vger.kernel.org, kuba@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt7601u: remove unused trace events
Message-ID: <20261218105548.20ea5256@gandalf.local.home>
In-Reply-To: <sashiko-outbox-276864@kernel.org>
References: <20261218065156.5637-1-sowmyatorra@gmail.com>
	<sashiko-outbox-276864@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 70F9B2002D
X-Stat-Signature: 5pe91u6jumgywpjw1px4u81oujrw1xir
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+xKPk72FCrs8H0KpIH5JMmzNgkWnrPnX0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BNr9Zs39v7MykjttJozyDZ5g9LPgS33JrGNbMU5enew=; b=BsIcEdTfuEmlu6vdBuZKMNk+kbfDVllMkoUiy6rnxOgsyrnE/D3UYRz+eyDmdwsFRCJdXq/Cj6zvLktyoAo4187BGUkSggy/iRkcxw0bZtntViQzdYPjjTiP5IR5XmYNlE2oAghdbyVnSVlKTceeRndVND1VCd42EWfJiicrBk0=
X-HE-Tag: 1797609349-975018
X-HE-Meta: U2FsdGVkX1++95LN8s3VQ0g7Eb8L1gqSTwMmNP/fMk0k8g7lOWN4bQcobJEhXlKg7PCS2M1zBGsMIJAHVKFBfnN3tfmpdHwQEsYajIqrw58XlkT8ERNswaibBv7j66ZH2BrS/QfNet0a1kkIns8v638TIPjhLG2oNrq8NIkLvDVRn3tvdpZ8OlI7bLOAeVh2mGpfR+5czksXiYbvrk0j49JJK3aogCzrQRY+AA2whLoxe1sMJqAw0s5kSUAmET0pdkWT6nJu3EkFdToUK5lIa9tVO3cQwlUZfQ9m/emLegANGcLyjkXNKa/LoKu84AnDIkoMcfx6jsVhkdPQ2JqR3KjLY8RQzZMO
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_075554_524716_AEF4EA40 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 07:02:42 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> Should the Fixes: tag be dropped here?  Removing unused trace events is a
> cleanup rather than a bug fix, and carrying a Fixes: tag in wireless
> queues the patch for automated -stable backporting.  Commit c869f77d6abb
> ("add mt7601u driver") is already referenced in the commit message body.

Sashiko needs to be updated because tracepoints take up memory when
compiled in and never used. On small memory systems, this makes a
difference. Individually they may not take up much, but as a whole they do.

I personally recommend adding the Fixes tag for removing of unused
tracepoints because it tells you where they started wasting memory. If a
subsystem doesn't want the Fixes tag then they are free to remove it. But
as the tracing maintainer, I strongly suggest keeping it.

Soon I'll be removing the UT=1 make option which triggers a warning when
there are unused tracepoints and make it warn on all builds.

-- Steve

