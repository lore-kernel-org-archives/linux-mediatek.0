Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1562606A334
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZCP5qS1;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=GR48VuCi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=hNjCRn9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:To:From:Reply-To:
	Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=; b=GZCP5qS1GLVcdqupaG4drPW5W1
	sSmi2gjxnRALR+mN8gcGg2oAsS6rZH7r6BZPhOgedxdU8AmwXv6hBhvL83ksC/pCQUmE1q7uKdykS
	FNHipTA1JZuiNyWZjtvQCqzLydNL796LKNJg3ZAm8dmLpw638fdg4NPzUcbCGFwGqSO85tX4kG19h
	eiNsF+VHZN68NhfvvC461FQGGqlwIu3FXQXaBdAyBMRAeCQCvGNDnzZIXRGZOxoJZch/FprR5duPX
	kkS7n2t0as9MPoyOqj2PMDabWpFhnlSj5aPjo3/7WKVoXQBqvQZDMofXNYaEqHZ/rwSASU2d45Fpv
	mef6CeBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzI-00000000aT5-2J6g;
	Fri, 11 Dec 2026 11:40:32 +0000
Received: from c177-16.smtp-out.ap-northeast-2.amazonses.com ([76.223.177.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzC-00000000aOE-2SV5
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989222;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=;
	b=GR48VuCilalRodBmY+BZQKUc2gtvKa3JbUWTfsowe7eEK4+PdPfyzgsrgIj4aEAL
	ApywGoJOV6oehEqUAyAkrrox0odhO+KBb6Trh57omfSUH/s3Xa3yWTBP/xJO4gunAS8
	Oo4NzqpKJcqLDfjhN/QC9MP80SLLWJ91QrtVjoFgdqTbQYvl9ovI2A5YDArse22UQN/
	WIeglc//rYu+3g6l1fDmPCbcYdftkBmzCXDABYtburlXE/cXtgy1BPEb/CSPxbNr4n4
	5LGKE8ee6mPaWfZDceuNueUKSYvztlkKwYgR1jQneQ45IjKl62gp8aKgYF17K0qIbsI
	wAP+ehlnsQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989222;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=;
	b=hNjCRn9AeyuC4Z8IxCyKVHry3/HngwfPKjCjXuxHT61B7tPWxsEdeeqRrX2q+alH
	t51UvLzZOK7pnS8CMxtmV5YNK6LYgzUFStpIfhsNjeSpGH0LwU8exlAPImrY3a+qMCp
	5OoC0HyCzI+AuEFxVol38GcSB1/IwoKhx7T8FvWk=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-mediatek@lists.infradead.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8C=E2=80=8B?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010c01a264e77e1a-98bab97f-2492-4e7e-84c9-e3e193d90977-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:22 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.16
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034026_757383_C575112B 
X-CRM114-Status: UNSURE (   1.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Our records show an outstanding balance on your AWS account. If the balance=
 remains unpaid, the account will be placed under suspension on 17 December=
 2026 and all running services will stop.

To avoid interruption, sign in to your AWS console and settle the outstandi=
ng amount.

Kind regards,
Accounts Team

https://us-east-2-billing-notice-5f7d.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8B=E2=80=8D

