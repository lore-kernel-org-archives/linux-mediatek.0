Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A07606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 11:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xNF0Gx+1;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=iW562mvT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DHNHllbbObhdvMf46D/68iMqHD8suot7D6XRxSUeJm4=; b=xNF0Gx+1B6MXuo
	YQAiw8GqAKhWcUKW3zbHYO+e8SrsRMApTXrByrn7qqGZNkHOWrCURBAdMMk7bribl4EdjZl8a8pZr
	/wFOGzCrJPZUhWagaWBw/xNElGVYcTA+QJhmtwPZ+f+ZRYF7wPi15owkB8AvrQej70yDwm7F9dwyi
	4NomNRbxQKMYZdhqZ0DwEj3yYTfge/l8hSJcTb9y3b8O4SOgE+5O3Wao8IHmpl1qnOWrxWjlm3yNG
	n9iJ4+/xK1gVcMNqtHNKn0X+ss6+vdKLEKY+S2YDxMrn7KEIJzYb2MbgaAUzwITo/HkBWkdqMz8k7
	TaRgEnfw2WBzF4sjwHdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxf5-00000002Ttc-1h5o;
	Sat, 02 Jan 2027 11:52:39 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxf1-00000002TsA-1VFb;
	Sat, 02 Jan 2027 11:52:37 +0000
Received: from abreu.speedport.ip (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 65CF04C4DE3C4F;
	Sat, 02 Jan 2027 12:52:19 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v2 2/2] mmc: mtk-sd: Do not warn about expected timeouts of card detection
Date: Sat,  2 Jan 2027 12:52:07 +0100
Message-ID: <20270102115209.173009-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270102115209.173009-1-pmenzel@molgen.mpg.de>
References: <20270102115209.173009-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798890739; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=DHNHllbbObhdvMf46D/68iMqHD8suot7D6XRxSUeJm4=; 
	b=iW562mvTBcpMsQ6wLxjvUykyk5Xyx5B3QnX28PBc0BTDq5UKgSaf4K362ZUqEJenN8RKE8CswUs7
	sbRApHwr4KEeBpLTYI+geYoFXxAhOGvmC8v0Zw7ekEO1rlE6ZzgUV7371furhSrB02OEQI4oneoA7g
	cfuNo3Xbir6nO+bfNf1X92pAEBMfcvx0+T98CzYIU9eCamvwt1c3/qorE/skmaWYj/6FyNM4xdEE7l
	RtQvhD4N7XLWfLNY7eLYiKNx6kN3f7zGI0aegT/obvxOfbntwIIkDclrkvTnj0z5oiyU6Ottrwcv2R
	nEBl2YxOzuWBuibDwIHHE1zjEjf+XjTw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_035235_567154_67894BD2 
X-CRM114-Status: GOOD (  16.06  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To find out if an SDIO, SD or (e)MMC card is present, the MMC core sends
commands which only some of these types answer. The timeouts of the
others are expected, and the core handles them. Since
commit 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_cmd_data")
the driver warns about each of them, for example on the Acer Chromebook
R13 (MT8173) with a working eMMC (11230000) and a working SDIO Wi-Fi
card (11260000):

    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=52 arg=00000C00; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=52 arg=80000C08; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=8 arg=000001AA; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=5 arg=00000000; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=55 arg=00000000; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=00000C00; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=80000C08; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=8 arg=000001AA; host->error=0x00000002

Device tree properties like `no-sdio` cannot avoid all of them. A slot
for SDIO cards needs the CMD52 reset, and mmc_sdio_pre_init() repeats it
and CMD8 each time it powers up the card again.

So, do not warn if the only error is a command timeout (REQ_CMD_TMO),
and the command is either a broadcast command with response
(MMC_CMD_BCR), which no card has to answer, or the CMD52 of
sdio_reset(). The type tells CMD5, CMD8 and CMD55 apart from
MMC_SLEEP_AWAKE, MMC_SEND_EXT_CSD and the CMD55 to a selected card,
which have the same opcodes. CRC errors, a busy controller, and timeouts
of all other commands are still reported, and if no card can be
initialized in the end, the MMC core says so. The debug message in
msdc_cmd_done() still covers the expected timeouts.

Tested on the Acer Chromebook R13: The warnings above are gone, and eMMC
(HS400) and Wi-Fi card (SDR104) work, also after suspend. An occasional
timeout of another CMD52, which wakes the Wi-Fi chip, is still reported:

    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=90000002; host->error=0x00000002

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    v2: Use macros for the argument of CMD52 (Roman Vivchar), drop the Fixes:
        tag, as only the log changes
    
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tests on the Chromebook were done with
    v1, on commit 4282ca8931bb8 with further fixes and an out-of-tree GPU driver.
    v2 is build-tested, and its condition was compared with the one of v1 for all
    2^32 arguments: They only differ if the RAW flag or the reserved bit 26 is
    set, which sdio_reset() never does.

 drivers/mmc/host/mtk-sd.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index b7a45d56d897f..1fc43e6ae4a50 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1345,8 +1345,32 @@ static void msdc_recheck_sdio_irq(struct msdc_host *host)
 	}
 }
 
+/*
+ * To find out which type of card is present, the MMC core sends commands which
+ * only some types answer. No response to these is not an error.
+ */
+static bool msdc_cmd_is_probe(struct mmc_command *cmd)
+{
+	/* Broadcast, for example CMD5, CMD8, and CMD55 without a card address */
+	if (mmc_cmd_type(cmd) == MMC_CMD_BCR)
+		return true;
+
+	if (cmd->opcode != SD_IO_RW_DIRECT)
+		return false;
+
+	/* sdio_reset() reads SDIO_CCCR_ABORT of function 0, and sets RES in it */
+	return FIELD_GET(SD_IO_RW_DIRECT_FUNC, cmd->arg) == 0 &&
+	       FIELD_GET(SD_IO_RW_DIRECT_ADDR, cmd->arg) == SDIO_CCCR_ABORT &&
+	       (!(cmd->arg & SD_IO_RW_DIRECT_WRITE) ||
+		(cmd->arg & SDIO_CCCR_ABORT_RES));
+}
+
 static void msdc_track_cmd_data(struct msdc_host *host, struct mmc_command *cmd)
 {
+	/* msdc_cmd_done() has a debug message for these */
+	if (host->error == REQ_CMD_TMO && msdc_cmd_is_probe(cmd))
+		return;
+
 	if (host->error &&
 	    ((!mmc_op_tuning(cmd->opcode) && !host->hs400_tuning) ||
 	     cmd->error == -ETIMEDOUT))
-- 
2.56.1


