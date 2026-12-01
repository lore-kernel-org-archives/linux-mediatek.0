Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C304606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 09:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SiubAFkV;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SeTif4PP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:CC:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kEjpEBER09MT4nu6yfGMqVjx+/1NNEG4ojArkVjKOVk=; b=SiubAFkVKv2uuSp97BCpuyvuEJ
	GSGui96LxENZ55lvAqFlmYTMNcF2ZwtZNxm8rziWDR+8bOCS1SDLLIufHILof+lC8pQ4KX8E3fecN
	oUqwLPxWB33izXhqcB3uzzxKBQq1FsaoZJZt6eP/rNsFNrUtMXbIXLpvLGEpqKPehHEkTeO1j3B9E
	0xi3cP/qS/EFthA18df1rtRIhuhqMykHv+IFA/fouSZunSvvXShKnNa+cXfDNQTvIoFauCa5fijUC
	7JG0KuW67e+BzcMBjcZgm2t21i+AjJhzlrwSkShMxK5yqlEOo8QT5nWdS7EAF7GNxodFm3lO7cMx7
	f/lNsH2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKHc-00000007DeU-3Twe;
	Tue, 01 Dec 2026 09:36:20 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKHY-00000007DcH-0s7P
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 09:36:19 +0000
X-UUID: a01ea28aed6a11f1a170bf5142e12a73-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:Subject:CC:To:From:Date; bh=kEjpEBER09MT4nu6yfGMqVjx+/1NNEG4ojArkVjKOVk=;
	b=SeTif4PPEGPHAohSW6ir6ztL92MJvaRUNFZ3YsOssVhwcLCG46suoXhQNWFaKCseesibzi2/lw6typ6Rcsgrsh+w7B8qEzxuL0JdfsmBLPRp4VPbrayOL2O21Rcu6SoG58XIR7+a+JDrS9J/K9q3pH8CjSfRAI33YWWb2Fxn9V4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:09d1a5d6-adf7-43d7-80e4-5518950f0415,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:1b4e264e-f39e-400e-9a83-1d28ebc663db,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a01ea28aed6a11f1a170bf5142e12a73-20261201
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <zhengping.zhang@airoha.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 544158164; Tue, 01 Dec 2026 02:36:03 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:36:00 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs11n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 17:36:00 +0800
Date: Tue, 1 Dec 2026 17:36:01 +0800
From: Zhengping Zhang <zhengping.zhang@airoha.com>
To: Linus Walleij <linusw@kernel.org>
CC: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, <lorenzo@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<brgl@kernel.org>, <naseefkm@gmail.com>, <benjamin.larsson@genexis.eu>,
	<linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<lei.dong@airoha.com>, <ansuelsmth@gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
Message-ID: <aw6VAQ0PjrKOgsd3@mediatek.com>
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu>
 <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
 <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013618_074828_CCCE3FE6 
X-CRM114-Status: GOOD (  11.89  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the clarification. I will address the issues, and post v2 of
the series.

Thanks,
Zhengping

On Mon, Nov 30, 2026 at 10:18:52PM +0100, Linus Walleij wrote:
> On Fri, Nov 20, 2026 at 7:39 AM Zhengping Zhang
> <zhengping.zhang@airoha.com> wrote:
> 
> > Thanks for the feedback. I investigated the formatting issues on my
> > side, but have not yet been able to reproduce the problem.
> 
> Maybe something transient. Ignore it, fix the issues found by
> Sashiko and others and repost the series. If b4 can work with
> the series then so can I.
> 
> Yours,
> Linus Walleij

